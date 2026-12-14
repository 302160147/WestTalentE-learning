<?php

namespace App\Controller\Admin;

use App\Entity\User;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\ChoiceField;
use EasyCorp\Bundle\EasyAdminBundle\Field\EmailField;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use JorisDugue\EasyAdminExtraBundle\Contract\ImportFieldsProviderInterface;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use Symfony\Component\Form\Extension\Core\Type\{PasswordType, RepeatedType};



class UserCrudController extends AbstractCrudController
{
    public function __construct(
        public UserPasswordHasherInterface $userPasswordHasher
    ) {}
    public static function getEntityFqcn(): string
    {
        return User::class;
    }

    public function configureFields(string $pageName): iterable
    {
        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('FullName')
            ->setLabel('Naam')
            ->onlyOnIndex();

        yield TextField::new('firstName')
            ->setLabel('Voornaam')
            ->hideOnIndex()
            ->setHelp('De voornaam van de nieuwe student of docent.');

        yield TextField::new('lastName')
            ->setLabel('Achternaam')
            ->hideOnIndex()
            ->setHelp('De achternaam van de nieuwe student of docent.');

        yield EmailField::new('email')
            ->setLabel('email')
            ->setHelp('De e-mail van de nieuwe student of docent.');

        yield AssociationField::new('niveau')
            ->setLabel('Niveau')
            ->autocomplete()
            ->setHelp('Het niveau voor de nieuwe student.');

        yield TextField::new('password')
            ->setFormType(RepeatedType::class)
            ->setFormTypeOptions([
                'type' => PasswordType::class,
                'first_options' => [
                    'label' => 'Password',
                    'hash_property_path' => 'password',
                ],
                'second_options' => ['label' => '(Repeat)'],
                'mapped' => false,
            ])
            ->setRequired($pageName === Crud::PAGE_NEW)
            ->onlyOnForms()
            ->setHelp('Het wachtwoord voor de nieuwe student of docent. Deze kunnen ze zelf later veranderen. ');

        yield ChoiceField::new('roles')
            ->setLabel('rol')
            ->allowMultipleChoices()
            ->renderAsBadges([
                'ROLE_ADMIN' => 'danger',
                'ROLE_TEACHER' => 'warning',
                'ROLE_USER' => 'secondary',
            ])
            ->setChoices([
                'Admin' => 'ROLE_ADMIN',
                'Teacher' => 'ROLE_TEACHER',
                'Student' => 'ROLE_STUDENT',
            ])
            ->setHelp('De rol voor de persoon die aangemaakt wordt. Hiermee kan aangegeven worden of iemand een student of docent is.');
    }
}
