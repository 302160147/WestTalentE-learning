<?php

namespace App\Controller\Admin;

use App\Entity\User;
use App\Repository\NiveauRepository;
use App\Service\CsvExporter;
use EasyCorp\Bundle\EasyAdminBundle\Collection\FieldCollection;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Factory\FilterFactory;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\ChoiceField;
use EasyCorp\Bundle\EasyAdminBundle\Field\EmailField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use JorisDugue\EasyAdminExtraBundle\Attribute\AdminImport;
use JorisDugue\EasyAdminExtraBundle\Contract\ImportFieldsProviderInterface;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Context\AdminContext;
use JorisDugue\EasyAdminExtraBundle\Field\TextImportField;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\PasswordType;
use Symfony\Component\Form\Extension\Core\Type\RepeatedType;
use EasyCorp\Bundle\EasyAdminBundle\Attribute\AdminRoute;
use EasyCorp\Bundle\EasyAdminBundle\Router\AdminUrlGenerator;
use Symfony\Component\HttpFoundation\RequestStack;
use Novora\EasyAdminBulkEditBundle\BulkEditAction;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Novora\EasyAdminBulkEditBundle\BulkEditField;
use Novora\EasyAdminBulkEditBundle\Workflow\BulkEditWorkflow;
use EasyCorp\Bundle\EasyAdminBundle\Dto\BatchActionDto;


#[AdminImport]

class MUserCrudController extends AbstractCrudController implements ImportFieldsProviderInterface
{
    private AdminUrlGenerator $adminUrlGenerator;
    private RequestStack $requestStack;
    public function __construct(AdminUrlGenerator $adminUrlGenerator, RequestStack $requestStack)
    {
        $this->adminUrlGenerator = $adminUrlGenerator;
        $this->requestStack = $requestStack;
    }

    public static function getEntityFqcn(): string
    {
        return User::class;
    }

    public function configureActions(Actions $actions): Actions
    {
        $actions->addBatchAction(
            BulkEditAction::new('bulkEdit', 'Bulk edit')
        );
        $exportAction = Action::new('export')
            ->linkToUrl(function () {
                $request = $this->requestStack->getCurrentRequest();

                return $this->adminUrlGenerator
                    ->setAll($request->query->all())
                    ->setAction('export')
                    ->generateUrl();
            })
            ->addCssClass('btn btn-success')
            ->setIcon('fa fa-download')
            ->createAsGlobalAction();

        return parent::configureActions($actions)

            ->add(Crud::PAGE_INDEX, $exportAction);
    }

    #[AdminRoute(path: '/export', name: 'export')]
    public function export(AdminContext $context, CsvExporter $csvExporter)

    {
        $fields = new FieldCollection($this->configureFields(Crud::PAGE_INDEX));
        $filters = $this->container->get(FilterFactory::class)->create($context->getCrud()->getFiltersConfig(), $fields, $context->getEntity());
        $queryBuilder = $this->createIndexQueryBuilder($context->getSearch(), $context->getEntity(), $fields, $filters);

        return $csvExporter->createResponseFromQueryBuilder(
            $queryBuilder,
            $fields,
            'students.csv'
        );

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
    public static function getImportFields(?string $importSet = null): array
    {
        return [
            TextImportField::new('email'),
            TextImportField::new('roles'),
            TextImportField::new('password'),
            TextImportField::new('firstName'),
            TextImportField::new('lastName'),
        ];
    }
    #[AdminRoute('/bulk-edit', name: 'bulk_edit', options: ['methods' => ['POST']])]
    public function bulkEdit(
        AdminContext $context,
        BatchActionDto $batchActionDto,
        BulkEditWorkflow $workflow,
        AdminUrlGenerator $urls,
    ): Response {
        $this->denyAccessUnlessGranted('ROLE_ADMIN');

        return $workflow->start(
            $batchActionDto,
            $context->getEntity()->getFqcn(),
            $urls->setController(self::class)
                ->setAction('bulkEditConfirm')
                ->generateUrl(),
        );
    }

    #[AdminRoute('/bulk-edit-confirm', name: 'bulk_edit_confirm', options: ['methods' => ['GET', 'POST']])]
    public function bulkEditConfirm(
        Request $request,
        AdminContext $context,
        BulkEditWorkflow $workflow,
        AdminUrlGenerator $urls,
        NiveauRepository $niveauRepository,
    ): Response {
        $this->denyAccessUnlessGranted('ROLE_ADMIN');

        $niveauChoices = [];
        foreach ($niveauRepository->findAll() as $niveau) {
            $niveauChoices[$niveau->getNiveau()] = $niveau->getId();
        }

        return $workflow->confirm(
            $request,
            $context->getEntity()->getFqcn(),
            [
                'roles' => [
                    'type' => ChoiceType::class,
                    'options' => [
                        'choices' => [
                            'Teacher' => 'ROLE_TEACHER',
                            'Student' => 'ROLE_STUDENT',
                        ],
                    ],
                ],
                'niveau' => [
                    'type' => ChoiceType::class,
                    'options' => [
                        'choices' => $niveauChoices,
                        'required' => false,
                    ],
                ],
            ],
            [
                'roles' => new BulkEditField(
                    'roles',
                    static function (User $user, string $role, string $niveau): void {
                        $user->setRoles([$role]);
                    },
                ),
                'niveau' => new BulkEditField(
                    'niveau',
                    static function (User $user, int|string|null $niveauId) use ($niveauRepository): void {
                        $niveau = $niveauId ? $niveauRepository->find($niveauId) : null;
                        $user->setNiveau($niveau);
                    },
                ),
            ],


            fn (User $user): bool => $this->isGranted('ROLE_ADMIN'),
            $urls->setController(self::class)
                ->setAction(Action::INDEX)
                ->unset('bulk_selection')
                ->generateUrl(),
        );
    }
}
