import { BrowserRouter, Routes, Route, Link } from 'react-router-dom';
import { SiteProvider } from './context/SiteContext';
import { AdminAuthProvider } from './context/AdminAuthContext';
import Home from './pages/Home';
import AdminLogin from './pages/AdminLogin';
import AdminLayout from './pages/AdminLayout';
import Dashboard from './admin/Dashboard';
import ProjectsAdmin from './admin/ProjectsAdmin';
import CategoriesAdmin from './admin/CategoriesAdmin';
import SliderAdmin from './admin/SliderAdmin';
import PagesAdmin from './admin/PagesAdmin';
import InboxAdmin from './admin/InboxAdmin';
import SettingsAdmin from './admin/SettingsAdmin';
import SheetsAdmin from './admin/SheetsAdmin';
import SecurityAdmin from './admin/SecurityAdmin';

function NotFound() {
  return (
    <div className="min-h-screen flex flex-col items-center justify-center gap-4 px-4" style={{ backgroundColor: 'var(--bg-main)' }}>
      <div className="font-display font-extrabold text-6xl" style={{ color: 'var(--accent)' }}>
        404
      </div>
      <p className="text-sm" style={{ color: 'var(--text-muted)' }}>
        Aradığınız sayfa bulunamadı.
      </p>
      <Link to="/" className="px-5 py-2.5 rounded-xl btn-primary text-sm font-semibold">
        Vitrine dön
      </Link>
    </div>
  );
}

export default function App() {
  return (
    <SiteProvider>
      <AdminAuthProvider>
        <BrowserRouter>
          <Routes>
            <Route path="/" element={<Home />} />
            <Route path="/admin/login" element={<AdminLogin />} />
            <Route path="/admin" element={<AdminLayout />}>
              <Route index element={<Dashboard />} />
              <Route path="projects" element={<ProjectsAdmin />} />
              <Route path="categories" element={<CategoriesAdmin />} />
              <Route path="slider" element={<SliderAdmin />} />
              <Route path="pages" element={<PagesAdmin />} />
              <Route path="inbox" element={<InboxAdmin />} />
              <Route path="settings" element={<SettingsAdmin />} />
              <Route path="sheets" element={<SheetsAdmin />} />
              <Route path="security" element={<SecurityAdmin />} />
            </Route>
            <Route path="*" element={<NotFound />} />
          </Routes>
        </BrowserRouter>
      </AdminAuthProvider>
    </SiteProvider>
  );
}
