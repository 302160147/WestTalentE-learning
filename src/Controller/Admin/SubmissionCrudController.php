<?php

namespace App\Controller\Admin;

use App\Entity\Submission;
use App\Entity\User;
use App\Entity\Assignment;
use App\Entity\AnswerOption;
use App\Entity\Lesson;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\DateField;

class SubmissionCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Submission::class;
    }

    public function configureFields(string $pageName): iterable
    {
        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('answerText')
            ->setLabel('antwoord')
            ->onlyOnIndex();

        yield TextField::new('isCorrect')
            ->setLabel('is het goed?')
            ->setHelp('Deze gedeelte is voornamelijk voor open vragen. Hier kan worden aangegeven of het goed is of niet. ');

        yield TextField::new('Feedback')
            ->setLabel('feedback')
            ->setHelp('Hier kan feedback gegeven worden voor de gemaakte opdracht. ');

        yield DateField::new('submittedAt')->renderAsChoice()
            ->onlyOnIndex();

        yield AssociationField::new('user')
            ->autocomplete(callback: static fn (User $user): string => sprintf('%s', $user->getId()))
            ->hideWhenUpdating();

        yield AssociationField::new('assignment')
            ->autocomplete(callback: static fn (Assignment $assignment): string => sprintf('%s', $assignment->getId()))
            ->hideWhenUpdating();

        yield AssociationField::new('answerOption')
            ->autocomplete(callback: static fn (AnswerOption $answeroption): string => sprintf('%s', $answeroption->getId()))
            ->hideWhenUpdating();

        yield AssociationField::new('lesson')
            ->autocomplete(callback: static fn (Lesson $lesson): string => sprintf('%s', $lesson->getId()))
            ->hideWhenUpdating();
    }
}
