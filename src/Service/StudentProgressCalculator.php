<?php

namespace App\Service;

use App\Entity\Assignment;
use App\Entity\Module;
use App\Entity\User;
use App\Repository\SubmissionRepository;

class StudentProgressCalculator
{
    public function __construct(private readonly SubmissionRepository $submissionRepository)
    {
    }

    /**
     * @return array{
     *     lessons: list<array{
     *         lesson: \App\Entity\Lesson,
     *         completed: bool,
     *         trackable: bool,
     *         assignments: list<array{question: ?string, completed: bool}>,
     *         completedAssignments: int,
     *         totalAssignments: int
     *     }>,
     *     completed: int,
     *     total: int,
     *     percentage: int,
     *     completedAssignments: int,
     *     totalAssignments: int
     * }
     */
    public function calculate(User $user, Module $module, ?Assignment $pendingAssignment = null): array
    {
        $submittedAssignmentIds = array_fill_keys(
            $this->submissionRepository->findSubmittedAssignmentIdsForUserAndModule($user, $module),
            true
        );
        if ($pendingAssignment?->getId() !== null) {
            $submittedAssignmentIds[(string) $pendingAssignment->getId()] = true;
        }

        $lessons = [];
        $completedLessons = 0;
        $trackableLessons = 0;
        $completedAssignments = 0;
        $totalAssignments = 0;

        foreach ($module->getLessons() as $lesson) {
            $lessonAssignments = [];
            $lessonCompletedAssignments = 0;
            foreach ($lesson->getAssignments() as $assignment) {
                $isCompleted = isset($submittedAssignmentIds[(string) $assignment->getId()]);
                if ($isCompleted) {
                    ++$lessonCompletedAssignments;
                }

                $lessonAssignments[] = [
                    'question' => $assignment->getQuestion(),
                    'completed' => $isCompleted,
                ];
            }

            $lessonTotalAssignments = count($lessonAssignments);
            $trackable = $lessonTotalAssignments > 0;
            $lessonCompleted = $trackable && $lessonCompletedAssignments === $lessonTotalAssignments;

            if ($trackable) {
                ++$trackableLessons;
                if ($lessonCompleted) {
                    ++$completedLessons;
                }
            }

            $completedAssignments += $lessonCompletedAssignments;
            $totalAssignments += $lessonTotalAssignments;
            $lessons[] = [
                'lesson' => $lesson,
                'completed' => $lessonCompleted,
                'trackable' => $trackable,
                'assignments' => $lessonAssignments,
                'completedAssignments' => $lessonCompletedAssignments,
                'totalAssignments' => $lessonTotalAssignments,
            ];
        }

        return [
            'lessons' => $lessons,
            'completed' => $completedLessons,
            'total' => $trackableLessons,
            'percentage' => $trackableLessons > 0
                ? (int) round($completedLessons / $trackableLessons * 100)
                : 0,
            'completedAssignments' => $completedAssignments,
            'totalAssignments' => $totalAssignments,
        ];
    }
}
