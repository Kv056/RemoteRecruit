import Foundation

protocol LocalJSONLoading {
    func load<T: Decodable>(
        fileName: String,
        type: T.Type
    ) throws -> T
}


final class LocalJSONLoader: LocalJSONLoading {

    func load<T: Decodable>(
        fileName: String,
        type: T.Type
    ) throws -> T {

        guard let url = Bundle.main.url(
            forResource: fileName,
            withExtension: "json"
        ) else {
            throw ServiceError.fileNotFound
        }

        let data = try Data(contentsOf: url)

        do {
            return try JSONDecoder().decode(
                T.self,
                from: data
            )
        } catch {
            throw ServiceError.decodingFailed
        }
    }
}