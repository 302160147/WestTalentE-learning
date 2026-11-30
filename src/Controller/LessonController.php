<?php

namespace App\Controller;

use App\Entity\Assignment;
use App\Entity\Lesson;
use App\Entity\Studentprogress;
use App\Entity\Submission;
use App\Entity\User;
use App\Form\SubmissionJType;
use App\Form\SubmissionOType;
use App\Form\SubmissionType;
use App\Repository\LessonRepository;
use App\Repository\StudentprogressRepository;
use App\Repository\SubmissionRepository;
use App\Service\StudentProgressCalculator;
use App\Service\SubmissionGrader;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\Routing\Attribute\Route;

class LessonController extends AbstractController
{
    #[Route('/lesson/{id}', name: 'app_lesson')]
    public function index(int $id, LessonRepository $lessonRepository, EntityManagerInterface $entityManager): Response
    {
        $lesson = $lessonRepository->find($id);
        if (!$lesson) {
            throw $this->createNotFoundException('Lesson not found');
        }

        $previousLesson = null;
        $nextLesson = null;
        if ($module = $lesson->getModule()) {
            $lessons = $module->getLessons()->toArray();
            $lessonIndex = array_search($lesson, $lessons, true);

            if ($lessonIndex !== false) {
                $previousLesson = $lessons[$lessonIndex - 1] ?? null;
                $nextLesson = $lessons[$lessonIndex + 1] ?? null;
            }
        }

        return $this->render('lesson/index.html.twig', [
            'lesson' => $lesson,
            'previousLesson' => $previousLesson,
            'nextLesson' => $nextLesson,
            'submissions' => $entityManager->getRepository(Submission::class)->findAll(),
        ]);
    }

    #[Route('/lesson/opdracht/{id}', name: 'app_opdracht')]
    public function opdracht(
        EntityManagerInterface $entityManager,
        StudentprogressRepository $studentprogressRepository,
        SubmissionRepository $submissionRepository,
        StudentProgressCalculator $studentProgressCalculator,
        int $id,
        Request $request
    ): Response {
        $assignment = $entityManager->getRepository(Assignment::class)->find($id);
        if (!$assignment instanceof Assignment || !$assignment->getLesson() instanceof Lesson) {
            throw $this->createNotFoundException('Assignment not found');
        }

        $user = $this->getUser();
        if (!$user instanceof User) {
            return $this->redirectToRoute('app_login');
        }

        $lesson = $assignment->getLesson();
        $existingSubmission = $submissionRepository->findOneBy(['user' => $user, 'assignment' => $assignment]);
        if ($existingSubmission instanceof Submission) {
            return $this->redirectToRoute('app_lesson_feedback', ['id' => $existingSubmission->getId()]);
        }

        $submission = (new Submission())->setAssignment($assignment);
        $formType = match ($assignment->getQuestionType()) {
            'Meerkeuze vraag' => SubmissionType::class,
            'Juist onjuist vraag' => SubmissionJType::class,
            'Open vraag' => SubmissionOType::class,
            default => throw $this->createNotFoundException('Unsupported assignment type'),
        };
        $form = $this->createForm($formType, $submission);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $submission = $form->getData();
            $submission
                ->setUser($user)
                ->setAssignment($assignment)
                ->setLesson($lesson)
                ->setSubmittedAt(new \DateTimeImmutable());

            $module = $lesson->getModule();
            if (
                $module
                && $user->getNiveau()
                && $module->getNiveau()?->getId() === $user->getNiveau()->getId()
                && in_array('ROLE_STUDENT', $user->getRoles(), true)
            ) {
                $progress = $studentprogressRepository->findOneBy([
                    'user' => $user,
                    'module' => $module,
                ]);
                if (!$progress) {
                    $progress = (new Studentprogress())
                        ->setUser($user)
                        ->setModule($module)
                        ->setStatus('Nog niet gestart');
                }

                $moduleProgress = $studentProgressCalculator->calculate($user, $module, $assignment);
                $progress
                    ->setLesson($lesson)
                    ->setCompletedLesson($moduleProgress['completed'])
                    ->setTotalLessons($moduleProgress['total']);

                if ($progress->getStatus() !== 'Goedgekeurd') {
                    $progress->setStatus(
                        $moduleProgress['total'] > 0 && $moduleProgress['completed'] >= $moduleProgress['total']
                            ? 'Voltooid'
                            : 'Bezig'
                    );
                }

                $entityManager->persist($progress);
            }

            $entityManager->persist($submission);
            $entityManager->flush();

            return $this->redirectToRoute('app_lesson_feedback', ['id' => $submission->getId()]);
        }

        return $this->render('lesson/opdracht.html.twig', [
            'form' => $form,
            'assignment' => $assignment,
            'lesson' => $lesson,
        ]);
    }
    #[Route('/lesson/feedback/{id}', name: 'app_lesson_feedback')]
    public function feedback(int $id, EntityManagerInterface $entityManager, SubmissionGrader $submissionGrader): Response
    {
        $submissions = $entityManager->getRepository(Submission::class)->find($id);
        if (!$submissions instanceof Submission || !$submissions->getAssignment()) {
            throw $this->createNotFoundException('Submission not found');
        }

        return $this->render('lesson/feedback.html.twig', [
            'assignments' => $submissions->getAssignment(),
            'submissions' => $submissions,
            'isCorrect' => $submissionGrader->isCorrect($submissions),
        ]);
    }
}
