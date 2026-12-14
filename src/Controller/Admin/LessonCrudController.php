<?php

namespace App\Controller\Admin;

use App\Entity\Lesson;
use App\Entity\Module;
use App\Entity\Chapter;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;

class LessonCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Lesson::class;
    }

    public function configureActions(Actions $actions): Actions
    {
        return $actions
            ->setPermission(Action::DELETE, 'ROLE_ADMIN')
            ->setPermission(Action::EDIT, 'ROLE_ADMIN');
    }

    public function configureFields(string $pageName): iterable{

        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('name')
            ->setLabel('Naam')
            ->setHelp('De naam voor de nieuwe les.');

        yield TextField::new('description')
            ->setLabel('Beschrijving')
            ->setHelp('Een beschrijven van de les (Dit kan een korte beschrijving zijn of mogelijk de paragraaf. Een voorbeeld hiervan is 1.1).');

        yield TextareaField::new('contents')->renderAsHtml()
            ->setLabel('Vragen')
            ->setHelp('Hier kan je het aantal vragen voor de les vermelden. ');

        yield AssociationField::new('module')->autocomplete(
            callback: static fn (module $module): string => sprintf('%s', $module->getName()))
            ->setHelp('De thema die bij de les hoort.');

        yield AssociationField::new('chapter')->autocomplete(
            callback: static fn (chapter $chapter): string => sprintf('%s', $chapter->getName()))
            ->setHelp('Het hoofdstuk dat bij de les hoort.');

    }
}
