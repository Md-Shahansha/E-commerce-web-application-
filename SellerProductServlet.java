package servlet;

import dao.ProductDAO;
import model.Product;

import java.io.File;
import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/SellerProductServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)
public class SellerProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        ProductDAO dao = new ProductDAO();
        List<Product> productList = dao.getAllProducts();

        request.setAttribute("productList", productList);

        request.getRequestDispatcher("/sellerProducts.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        ProductDAO dao = new ProductDAO();

        String action = request.getParameter("action");

        if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            dao.deleteProduct(id);

            response.sendRedirect(
                    request.getContextPath()
                    + "/SellerProductServlet");

            return;
        }

        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");

        double price = 0;

        if (priceStr != null && !priceStr.isEmpty()) {
            price = Double.parseDouble(priceStr);
        }

        Part imagePart = request.getPart("image");
        String fileName = imagePart.getSubmittedFileName();

        String uploadPath =
                getServletContext().getRealPath("/images");

        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        if (fileName != null && !fileName.isEmpty()) {

            imagePart.write(
                    uploadPath
                    + File.separator
                    + fileName);
        }

        Product product = new Product();

        product.setName(name);
        product.setPrice(price);
        product.setImage(fileName);

        boolean success = dao.addProduct(product);

        if (success) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/SellerProductServlet");

        } else {

            response.getWriter()
                    .println("Product Upload Failed");
        }
    }
}
