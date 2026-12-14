<?php

namespace App\Controller\Admin;

use App\Entity\Module;
use App\Entity\Niveau;
use App\Entity\Vak;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;

class ModuleCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Module::class;
    }

    public function configureActions(Actions $actions): Actions
    {
        return $actions
            ->setPermission(Action::DELETE, 'ROLE_ADMIN')
            ->setPermission(Action::EDIT, 'ROLE_ADMIN');
    }

    public function configureFields(string $pageName): iterable
    {
        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('name')
            ->setLabel('Naam')
            ->setHelp('De naam voor het nieuwe thema');


        yield AssociationField::new('vak')
            ->autocomplete(callback: static fn (Vak $vak): string => sprintf('%s', $vak->getName()))
            ->setHelp('Hier kies je het vak dat bij het nieuwe thema hoort');


        yield AssociationField::new('niveau')
            ->autocomplete(callback: static fn (niveau $module): string => sprintf('%s', $module->getNiveau()))
            ->setHelp('Hier kies je het niveau dat bij het nieuwe thema hoort ');
    }
}
