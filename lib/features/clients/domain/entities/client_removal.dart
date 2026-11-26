/// What `DELETE /clients/{id}` did. The server deletes a client with no
/// project history and archives one that has any; the caller cannot choose.
enum ClientRemoval { deleted, archived }
