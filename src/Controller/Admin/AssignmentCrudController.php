<?php

namespace App\Controller\Admin;

use App\Entity\Assignment;
use App\Entity\Lesson;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\ChoiceField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;

class AssignmentCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Assignment::class;
    }

    public function configureFields(string $pageName): iterable{

        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextareaField::new('question')->renderAsHtml()
            ->setLabel('Wat is de vraag')
            ->setHelp('Hier plaats je de vraag dat een student zal maken. Als voorbeeld: Waarom is het belangrijk om naar school te gaan? ');

        yield ChoiceField::new('questionType')->autocomplete()
            ->setLabel('Soort vraag')
            ->renderAsBadges([
                'Meerkeuze vraag' => 'info',
                'Open vraag' => 'primary',
                'Juist onjuist vraag' => 'success',
            ])
            ->setChoices([
                'Meerkeuze vraag' => 'Meerkeuze vraag',
                'Open vraag' => 'Open vraag',
                'Juist onjuist vraag' => 'Juist onjuist vraag',
            ])
            ->setHelp('Hier meld je wat voor soort vraag de nieuwe vraag zal zijn. De opties zijn: Meerkeuze, Open en Juist / onjuist. Als voorbeeld de vraag "Waarom is het belangrijk om naar school te gaan?" Kan mogelijk een open vraag of een meerkeuze vraag zijn. ');

        yield AssociationField::new('lesson')->autocomplete(
            callback: static fn (lesson $module): string => sprintf('%s', $module->getName()))
            ->setHelp('De les die bij de nieuwe vraag hoort.');
    }
}
