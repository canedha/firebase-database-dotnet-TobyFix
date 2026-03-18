namespace Firebase.TobyFix.Database.Query
{
    using System;

    /// <summary>
    /// Appends timeout=... to the url.
    /// Uses Firebase REST server-side read timeout semantics.
    /// </summary>
    public sealed class TimeoutQuery : ParameterQuery
    {
        private readonly Func<string> timeoutFactory;

        public TimeoutQuery(FirebaseQuery parent, Func<string> timeoutFactory, FirebaseClient client)
            : base(parent, () => "timeout", client)
        {
            this.timeoutFactory = timeoutFactory ?? throw new ArgumentNullException(nameof(timeoutFactory));
        }

        protected override string BuildUrlParameter(FirebaseQuery child)
        {
            return this.timeoutFactory();
        }
    }
}