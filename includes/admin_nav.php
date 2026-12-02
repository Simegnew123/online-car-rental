<?php
/**
 * Admin sub-navigation bar — included on all admin pages.
 * Provides quick links to all admin sections + "Back to Dashboard" button.
 * Highlight the current page for better UX.
 */
$currentAdminPage = basename($_SERVER['PHP_SELF']);
?>
<nav class="admin-subnav">
    <div class="admin-subnav-inner">
        <a href="<?= APP_URL ?>/admin/dashboard.php"
           class="admin-subnav-link <?= $currentAdminPage === 'dashboard.php' ? 'active' : '' ?>">
            &#128202; Dashboard
        </a>
        <a href="<?= APP_URL ?>/admin/cars.php"
           class="admin-subnav-link <?= in_array($currentAdminPage, ['cars.php','add_car.php','edit_car.php','delete_car.php']) ? 'active' : '' ?>">
            &#128663; Vehicles
        </a>
        <a href="<?= APP_URL ?>/admin/bookings.php"
           class="admin-subnav-link <?= in_array($currentAdminPage, ['bookings.php','handover.php']) ? 'active' : '' ?>">
            &#128221; Bookings
        </a>
        <a href="<?= APP_URL ?>/admin/users.php"
           class="admin-subnav-link <?= $currentAdminPage === 'users.php' ? 'active' : '' ?>">
            &#128101; Users
        </a>
        <a href="<?= APP_URL ?>/admin/gps_tracking.php"
           class="admin-subnav-link <?= $currentAdminPage === 'gps_tracking.php' ? 'active' : '' ?>">
            &#128205; GPS Tracking
        </a>
        <a href="<?= APP_URL ?>/admin/reports.php"
           class="admin-subnav-link <?= $currentAdminPage === 'reports.php' ? 'active' : '' ?>">
            &#128200; Reports
        </a>
        <a href="<?= APP_URL ?>/admin/settings.php"
           class="admin-subnav-link <?= $currentAdminPage === 'settings.php' ? 'active' : '' ?>">
            &#9881; Settings
        </a>
    </div>
</nav>
