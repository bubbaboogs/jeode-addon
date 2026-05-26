---@meta

---@alias HttpMethod
---| 'GET'
---| 'POST'
---| 'PUT'
---| 'PATCH'
---| 'DELETE'

---@class RequestOptions
---@field url string
---@field method HttpMethod?
---@field headers {[string]: string}?
---@field body string?
---@field query {[string]: string}?
RequestOptions = {}

---@class RequestResponse
---@field ok boolean
---@field statusCode number
---@field statusMessage string e.g. "OK", "Not Found"
---@field headers {[string]: string}
---@field body string Binary safe, empty string if none
RequestResponse = {}

---@class net
---A class containing functions for making network requests and encoding/decoding related data.
net = {}

---@param value any The value to encode as JSON
---@return string json The JSON string representation of the value
---Encodes a lua value as a JSON string.
function net.jsonEncode(value) end

---@param json string The JSON string to decode
---@return any value The value represented by the JSON string
---Decodes a JSON string as a lua value.
function net.jsonDecode(json) end

---@param value string The string to URL encode
---@return string encoded The URL-encoded version of the string
---Encodes a string as a URL-encoded string. This encodes spaces as +.
function net.urlEncode(value) end

---@param value string The string to URL encode
---@param binaryMode boolean? Whether to encode the string in binary mode, which encodes spaces as %20 instead of +
---@return string encoded The URL-encoded version of the string
---Encodes a string as a URL-encoded string with the option to use binary mode. In binary mode, spaces are encoded as %20 instead of +.
function net.urlEncode(value, binaryMode) end

---@param value string The URL-encoded string to decode
---@return string decoded The decoded version of the URL-encoded string
---Decodes a URL-encoded string. This decodes + as spaces.
function net.urlDecode(value) end

---@param value string The URL-encoded string to decode
---@param binaryMode boolean? Whether the string is encoded in binary mode, which decodes %20 as spaces instead of +
---@return string decoded The decoded version of the URL-encoded string
---Decodes a URL-encoded string. If binaryMode is true, this decodes %20 as spaces instead of +. Otherwise, it decodes + as spaces.
function net.urlDecode(value, binaryMode) end

---@param url string The URL to make a GET request to
---@return RequestResponse response The response from the server
---Makes a simple GET request to the specified URL.
function net.request(url) end

---@param options RequestOptions The options for the request
---@return RequestResponse response The response from the server
---Makes a network request with the specified options. The options table can include the following fields:
---- url (string, required): The URL to make the request to.
---- method (string, optional): The HTTP method to use (e.g. "GET", "POST", "PUT", "PATCH", "DELETE"). Defaults to "GET".
---- headers (table, optional): A table of headers to include in the request. The keys are the header names and the values are the header values.
---- body (string, optional): The body of the request, for methods like POST or PUT.
---- query (table, optional): A table of query parameters to include in the URL. The keys are the parameter names and the values are the parameter values.
function net.request(options) end

return net