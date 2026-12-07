public with sharing class TokenService {

    public static String refreshAccessToken(String refreshToken) {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.example-saas.com/oauth/token');
        req.setMethod('POST');
        req.setBody('grant_type=refresh_token&refresh_token='
            + EncodingUtil.urlEncode(refreshToken, 'UTF-8'));
        HttpResponse res = new Http().send(req);

        Map<String, Object> body = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        String accessToken = (String) body.get('access_token');
        System.debug('Refreshed access token: ' + accessToken);
        return accessToken;
    }
}
