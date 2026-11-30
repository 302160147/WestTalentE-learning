<?php

namespace App\Service;

use App\Entity\Assignment;
use App\Entity\Submission;

class SubmissionGrader
{
    public function isCorrect(Submission $submission): ?bool
    {
        $explicitCorrectness = $this->getExplicitCorrectness($submission->getIsCorrect());
        if ($explicitCorrectness !== null) {
            return $explicitCorrectness;
        }

        $assignment = $submission->getAssignment();
        if (!$assignment instanceof Assignment) {
            return null;
        }

        $markedCorrectOptions = [];
        $legacyCorrectAnswers = [];
        foreach ($assignment->getAnswerOptions() as $answerOption) {
            $correctness = $this->getExplicitCorrectness($answerOption->getIsCorrect());

            if ($correctness === true) {
                $markedCorrectOptions[] = $answerOption->getOptionText();
            } elseif ($correctness === null && trim((string) $answerOption->getIsCorrect()) !== '') {
                $legacyCorrectAnswers = $this->normalizeAnswers($answerOption->getIsCorrect());
            }
        }

        if ($markedCorrectOptions !== []) {
            $selectedOptions = [];
            foreach ($submission->getAnswerOption() as $answerOption) {
                $selectedOptions[] = $answerOption->getOptionText();
            }

            return $this->normalizeAnswerList($markedCorrectOptions)
                === $this->normalizeAnswerList($selectedOptions);
        }

        if ($legacyCorrectAnswers !== []) {
            return $legacyCorrectAnswers === $this->normalizeAnswers($submission->getAnswerText() ?? '');
        }

        return null;
    }

    /**
     * @return list<string>
     */
    private function normalizeAnswers(string $answers): array
    {
        return $this->normalizeAnswerList(explode(',', $answers));
    }

    /**
     * @param list<string> $answers
     * @return list<string>
     */
    private function normalizeAnswerList(array $answers): array
    {
        $normalized = array_map(static fn (string $answer): string => mb_strtolower(trim($answer)), $answers);
        $normalized = array_values(array_filter($normalized, static fn (string $answer): bool => $answer !== ''));
        sort($normalized);

        return $normalized;
    }

    private function getExplicitCorrectness(?string $value): ?bool
    {
        return match (mb_strtolower(trim((string) $value))) {
            '1', 'true', 'yes', 'ja', 'goed', 'correct' => true,
            '0', 'false', 'no', 'nee', 'fout', 'incorrect' => false,
            default => null,
        };
    }
}
