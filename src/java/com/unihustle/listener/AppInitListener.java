package com.unihustle.listener;

import com.unihustle.dao.AdminDAO;
import com.unihustle.model.Admin;
import com.unihustle.util.PasswordUtil;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

/** On startup: creates the default administrator if the Admin table is empty. */
@WebListener
public class AppInitListener implements ServletContextListener {

    private static final Logger LOG = Logger.getLogger(AppInitListener.class.getName());

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            AdminDAO dao = new AdminDAO();
            if (dao.countAdmins() == 0) {
                Admin a = new Admin();
                a.setAdminName("System Administrator");
                a.setEmail("admin@unihustle.com");
                a.setPassword(PasswordUtil.hash("admin123"));
                dao.addAdmin(a);
                LOG.info("Default admin created: admin@unihustle.com / admin123");
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Could not seed admin. Is Derby running and sql/schema.sql executed?", e);
        }
    }

    @Override public void contextDestroyed(ServletContextEvent sce) { }
}
