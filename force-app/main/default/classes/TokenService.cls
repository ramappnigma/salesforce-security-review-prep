public with sharing class TokenService {

    public static String refreshAccessToken(String refreshToken) {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:Example_SaaS_API/oauth/token');
        req.setMethod('POST');
        req.setBody('grant_type=refresh_token&refresh_token='
            + EncodingUtil.urlEncode(refreshToken, 'UTF-8'));
        HttpResponse res = new Http().send(req);

        Map<String, Object> body = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        return (String) body.get('access_token');
    }
}
