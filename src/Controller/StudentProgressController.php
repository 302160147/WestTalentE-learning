<?php

namespace App\Controller;

use App\Entity\User;
use App\Entity\Studentprogress;
use App\Repository\ModuleRepository;
use App\Repository\StudentprogressRepository;
use App\Repository\SubmissionRepository;
use App\Repository\UserRepository;
use App\Service\StudentProgressCalculator;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpKernel\Exception\BadRequestHttpException;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class StudentProgressController extends AbstractController
{
    #[Route('/student/progress', name: 'app_student_progress')]
    public function index(UserRepository $userRepository): Response
    {
        $this->denyUnlessTeacherOrAdmin();

        $studentRows = array_map(
            static fn (User $student): array => [
                'student' => $student,
                'niveau' => $student->getNiveau(),
            ],
            array_values(array_filter(
                $userRepository->findAll(),
                static fn (User $user): bool => in_array('ROLE_STUDENT', $user->getRoles(), true)
            ))
        );

        return $this->render('student_progress/index.html.twig', [
            'studentRows' => $studentRows,
        ]);
    }

    #[Route('/student/progress/{studentId}', name: 'app_student_progress_detail', methods: ['GET'])]
    public function detail(
        int $studentId,
        UserRepository $userRepository,
        StudentprogressRepository $studentprogressRepository,
        StudentProgressCalculator $studentProgressCalculator
    ): Response {
        $this->denyUnlessTeacherOrAdmin();

        $student = $userRepository->find($studentId);
        if (!$student || !in_array('ROLE_STUDENT', $student->getRoles(), true)) {
            throw $this->createNotFoundException('Student not found.');
        }

        $niveau = $student->getNiveau();
        $progressByModule = [];
        foreach ($studentprogressRepository->findBy(['user' => $student]) as $progress) {
            if ($progress->getModule()) {
                $progressByModule[$progress->getModule()->getId()] = $progress;
            }
        }

        $studentModules = [];
        foreach ($niveau?->getModules() ?? [] as $module) {
            $moduleProgress = $studentProgressCalculator->calculate($student, $module);
            $progress = $progressByModule[$module->getId()] ?? null;
            $studentModules[] = [
                'module' => $module,
                'lessons' => $moduleProgress['lessons'],
                'completed' => $moduleProgress['completed'],
                'total' => $moduleProgress['total'],
                'percentage' => $moduleProgress['percentage'],
                'status' => $progress?->getStatus() ?? 'Nog niet gestart',
                'completedAssignments' => $moduleProgress['completedAssignments'],
                'totalAssignments' => $moduleProgress['totalAssignments'],
            ];
        }

        return $this->render('student_progress/detail.html.twig', [
            'student' => $student,
            'studentModules' => $studentModules,
        ]);
    }

    #[Route('/student/progress/{studentId}/status', name: 'app_student_progress_status', methods: ['POST'])]
    public function updateStatus(
        int $studentId,
        Request $request,
        UserRepository $userRepository,
        ModuleRepository $moduleRepository,
        StudentprogressRepository $studentprogressRepository,
        StudentProgressCalculator $studentProgressCalculator,
        EntityManagerInterface $entityManager
    ): Response {
        $this->denyUnlessTeacherOrAdmin();

        $student = $userRepository->find($studentId);
        $module = $moduleRepository->find($request->request->getInt('moduleId'));
        $status = $request->request->get('status');
        $token = $request->request->get('_token');

        $studentNiveau = $student?->getNiveau();
        $moduleNiveau = $module?->getNiveau();

        if (
            !$student
            || !in_array('ROLE_STUDENT', $student->getRoles(), true)
            || !$module
            || !$studentNiveau
            || !$moduleNiveau
            || $studentNiveau->getId() !== $moduleNiveau->getId()
        ) {
            throw $this->createNotFoundException('Student or module not found.');
        }

        if (!$this->isCsrfTokenValid('progress-status-' . $studentId, is_string($token) ? $token : '')) {
            throw $this->createAccessDeniedException('Invalid CSRF token.');
        }

        $allowedStatuses = ['Nog niet gestart', 'Bezig', 'Voltooid', 'Goedgekeurd'];
        if (!is_string($status) || !in_array($status, $allowedStatuses, true)) {
            throw new BadRequestHttpException('Invalid progress status.');
        }

        $progress = $studentprogressRepository->findOneBy([
            'user' => $student,
            'module' => $module,
        ]);

        if (!$progress) {
            $progress = (new Studentprogress())
                ->setUser($student)
                ->setModule($module)
                ->setCompletedLesson(0)
                ->setTotalLessons(0);
        }

        $moduleProgress = $studentProgressCalculator->calculate($student, $module);
        $progress
            ->setCompletedLesson($moduleProgress['completed'])
            ->setTotalLessons($moduleProgress['total']);
        $progress->setStatus($status);
        $entityManager->persist($progress);
        $entityManager->flush();

        $this->addFlash('success', 'Voortgangsstatus bijgewerkt.');

        return $this->redirectToRoute('app_student_progress_detail', ['studentId' => $studentId]);
    }

    private function denyUnlessTeacherOrAdmin(): void
    {
        if (!$this->isGranted('ROLE_TEACHER') && !$this->isGranted('ROLE_ADMIN')) {
            throw $this->createAccessDeniedException();
        }
    }
}
