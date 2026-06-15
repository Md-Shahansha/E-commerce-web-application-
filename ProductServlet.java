
package servlet;

import dao.ProductDAO;
import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ProductServlet")
@MultipartConfig
public class ProductServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        ProductDAO dao = new ProductDAO();

        // ADD PRODUCT
        if ("add".equals(action)) {

            String name = request.getParameter("name");

            double price = Double.parseDouble(
                    request.getParameter("price"));

            Part part = request.getPart("image");

            String fileName =
                    part.getSubmittedFileName();

            // Permanent Folder
            String uploadPath = "D:/MyShopImages";

            File folder = new File(uploadPath);

            if (!folder.exists()) {
                folder.mkdirs();
            }

            if (fileName != null && !fileName.isEmpty()) {

                part.write(
                        uploadPath
                        + File.separator
                        + fileName
                );
            }

            dao.addProduct(name, price, fileName);
        }

        // DELETE PRODUCT
        else if ("delete".equals(action)) {

            int id = Integer.parseInt(
                    request.getParameter("id"));

            dao.deleteProduct(id);
        }

        // UPDATE PRODUCT
        else if ("update".equals(action)) {

            int id = Integer.parseInt(
                    request.getParameter("id"));

            String name =
                    request.getParameter("name");

            double price = Double.parseDouble(
                    request.getParameter("price"));

            dao.updateProduct(id, name, price);
        }

        response.sendRedirect("products.jsp");
    }
}