<?php

namespace App\Controller\Admin;

use EasyCorp\Bundle\EasyAdminBundle\Attribute\AdminDashboard;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use EasyCorp\Bundle\EasyAdminBundle\Config\Dashboard;
use EasyCorp\Bundle\EasyAdminBundle\Config\MenuItem;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractDashboardController;
use Symfony\Component\HttpFoundation\Response;


#[AdminDashboard(routePath: '/admin', routeName: 'admin')]
class DashboardController extends AbstractDashboardController
{
    public function index(): Response
    {

        return $this->render('admin/adminhome.html.twig');


        // Option 1. You can make your dashboard redirect to some common page of your backend
        //
        // return $this->redirectToRoute('admin_user_index');

        // Option 2. You can make your dashboard redirect to different pages depending on the user
        //
        // if ('jane' === $this->getUser()->getUsername()) {
        //     return $this->redirectToRoute('...');
        // }

        // Option 3. You can render some custom template to display a proper dashboard with widgets, etc.
        // (tip: it's easier if your template extends from @EasyAdmin/page/content.html.twig)
        //
        // return $this->render('some/path/my-dashboard.html.twig');
    }

    public function configureDashboard(): Dashboard
    {
        return Dashboard::new()
            ->setTitle('West Talent E-Learning');
    }

    public function configureMenuItems(): iterable
    {
        yield MenuItem::linkToDashboard('Dashboard', 'fa fa-home');
        yield MenuItem::linkTo(ModuleCrudController::class, 'Thema', 'fa fa-folder');
        yield MenuItem::linkTo(ChapterCrudController::class, 'Hoofdstuk', 'fas fa-file');
        yield MenuItem::linkTo(LessonCrudController::class, 'Lessen', 'fa fa-book');
        yield MenuItem::linkTo(AssignmentCrudController::class, 'Opdrachten', 'fa fa-tags');
        yield MenuItem::linkTo(AnswerOptionCrudController::class, 'Vraag opties', 'fa fa-tasks');
        yield MenuItem::linkTo(PageCrudController::class, "Pagina's", 'fa fa-folder-open');
        yield MenuItem::linkTo(HardWordsCrudController::class, 'Moeilijke woorden', 'fas fa-comment-alt');
        yield MenuItem::linkTo(SubmissionCrudController::class, 'Feedback', 'fa fa-check');
        yield MenuItem::linkTo(UserCrudController::class, 'Gebruikers', 'fa fa-users');
        yield MenuItem::linkTo(MUserCrudController::class, 'Importeer meerdere studenten', 'fa fa-users');
    }

    public function configureActions(): Actions
    {
        return parent::configureActions()
            ->add(Crud::PAGE_INDEX, Action::DETAIL);
    }
}
