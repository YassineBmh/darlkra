package com.configs;

import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

public class UploadUtil {

    // Répertoire de stockage persistant
    public static final String UPLOAD_DIR = System.getProperty("user.home") + File.separator + "darlekra_uploads";

    static {
        File dir = new File(UPLOAD_DIR);
        if (!dir.exists()) {
            dir.mkdirs();
        }
    }

    /**
     * Sauvegarde un fichier uploadé (Part) et retourne son nom unique.
     */
    public static String saveUploadedFile(Part part, String webappUploadPath) throws IOException {
        if (part == null || part.getSize() == 0) {
            return null;
        }

        String submittedFileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
        String extension = "";
        int dotIndex = submittedFileName.lastIndexOf('.');
        if (dotIndex >= 0) {
            extension = submittedFileName.substring(dotIndex);
        }

        String uniqueFileName = UUID.randomUUID().toString() + extension;

        // 1. Sauvegarde dans le dossier persistant
        Path targetPath = Paths.get(UPLOAD_DIR, uniqueFileName);
        Files.copy(part.getInputStream(), targetPath, StandardCopyOption.REPLACE_EXISTING);

        // 2. Si un chemin webapp est fourni, sauvegarder aussi pour accès direct
        if (webappUploadPath != null) {
            File webDir = new File(webappUploadPath);
            if (!webDir.exists()) {
                webDir.mkdirs();
            }
            Path webPath = Paths.get(webappUploadPath, uniqueFileName);
            try {
                Files.copy(targetPath, webPath, StandardCopyOption.REPLACE_EXISTING);
            } catch (Exception ignored) {}
        }

        return uniqueFileName;
    }
}
