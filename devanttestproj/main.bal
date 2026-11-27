import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /hello on httpDefaultListener {
    resource function get greet() returns json|error {
        do {
            return "Hello from BI";
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}
