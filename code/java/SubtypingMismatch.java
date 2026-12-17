class File {
    void write(String data) { 
        /* saves data */ 
    }
}

class ReadOnlyFile extends File {
    @Override
    void write(String data) {
        throw new RuntimeException("Read-only");
    }
}

void saveLogs(List<File> files) {
    // Crashes on ReadOnlyFile!
    files.forEach(f -> f.write("OK"));
}