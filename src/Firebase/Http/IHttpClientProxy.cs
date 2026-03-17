using System;
using System.Net.Http;

namespace Firebase.TobyFix
{
    public interface IHttpClientProxy : IDisposable
    {
        HttpClient GetHttpClient();
    }
}

