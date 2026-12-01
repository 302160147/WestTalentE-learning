<?php

namespace App\Controller;

use App\Entity\Module;
use App\Entity\User;
use App\Entity\HardWords;
use App\Entity\Chapter;
use App\Repository\ChapterRepository;
use App\Repository\ModuleRepository;
use App\Repository\SubmissionRepository;
use App\Service\SubmissionGrader;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class ModuleController extends AbstractController
{
    #[Route('/niveau/{niveau}/module/{module}', name: 'app_module')]
    public function index(
        int $niveau,
        int $module,
        ModuleRepository $moduleRepository,
        SubmissionRepository $submissionRepository,
        SubmissionGrader $submissionGrader,
        ChapterRepository $chapterRepository,
    ): Response {
        $moduleEntity = $moduleRepository->find($module);
        $chapters = $chapterRepository->findAll();

        if (!$moduleEntity || $moduleEntity->getNiveau()->getId() !== $niveau) {
            throw $this->createNotFoundException('Module not found');
        }

        $lessonResults = [];
        $user = $this->getUser();
        if ($user instanceof User) {
            $submissionsByAssignment = [];
            foreach ($submissionRepository->findForUserAndModule($user, $moduleEntity) as $submission) {
                $assignmentId = $submission->getAssignment()?->getId();
                if ($assignmentId !== null) {
                    $submissionsByAssignment[$assignmentId] = $submission;
                }
            }

            foreach ($moduleEntity->getLessons() as $lesson) {
                $assignments = $lesson->getAssignments();
                $allCorrect = $assignments->count() > 0;
                $hasIncorrectAnswer = false;

                foreach ($assignments as $assignment) {
                    $submission = $submissionsByAssignment[$assignment->getId()] ?? null;
                    if (!$submission) {
                        $allCorrect = false;
                        continue;
                    }

                    $isCorrect = $submissionGrader->isCorrect($submission);
                    if ($isCorrect === false) {
                        $hasIncorrectAnswer = true;
                    }
                    if ($isCorrect !== true) {
                        $allCorrect = false;
                    }
                }

                if ($allCorrect) {
                    $lessonResults[$lesson->getId()] = 'correct';
                } elseif ($hasIncorrectAnswer) {
                    $lessonResults[$lesson->getId()] = 'incorrect';
                }
            }
        }

        return $this->render('module/index.html.twig', [
            'module' => $moduleEntity,
            'lessonResults' => $lessonResults,
            'chapters' => $chapters,
        ]);
    }
    #[Route('/module/{module}/woorden/{id}', name: 'app_lesson_woorden')]
    public function words(EntityManagerInterface $entityManager, int $id, int $module): Response
    {
        $modules = $entityManager->getRepository(Module::class)->findBy(['id' => $module]);
        $chapters = $entityManager->getRepository(Chapter::class)->find($id);
        return $this->render('module/word.html.twig',[
            'chapters' => $chapters,
            'modules' => $modules,
        ]);

    }
}
