Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567730;
	b=lhPCiDzguWbg/LeBIKSH6sOn8fPq9Tx2uKT+ZKAqDTe71n8AvbQhgi5uiJCtJb2NoY+J
	 4EqDXTFL85ygcFD0E2JAz91lHguY/vrxSPIzCm2nlJ5CL8QTPt5978DfqeTLAtrYTt2zQ
	 PHVABjmTZa4fzuMr/IZRo/7tMYXjeYxAu7bg6cyr4SOy9D9KAPCIbKOsb8VPZyd2/cU7n
	 lPMzfJMzrorTi+UXZbKYonDjuYOAgvA0hL1ckA8qM+6lrnBnLaqmi88K/PfJUv9ZD3//U
	 GygCKVuWvXRuAbB8jO9tPZSQlNXwqNFsnwkA8MlKc/w2tcbDTUts5UxgDP1H6YDy8lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567730;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2q58sHnQW1QIfhnlOCQqdnC9+5HQZqKC29V7HDvsf/Y=;
	b=JIsWlSF32tOZ6uihpMPSwCLma0whU5L8lXZFR0YbqCeJf6l3WHxlZYkULr5U17UkaTE6
	 yZV2N4ORV+33TwVhsf/6XetL8I5oKtgM+YTdm1gIKHyMrZ4pbDQiTyhEDV6aJsir5JVjU
	 o5Na46b4TKmySyap5i3w/eRWIWHDS7CoUpg0KSnnYDAqg9YRa0MUx4X0M9LbTIUjklrFr
	 IPEVUyRYiK6DkhtLJ0V7OrprOnjHBBBxlPlfoOEj5Be1yQn0hMnrbfX6gCo7gaMJiCwIf
	 0YTTqpis0M6cYrU9b4Z3hBliZm0eARCcpE9eDdENcYbaK/zZK5kEIYqTKisWZ7N8rKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMiXSVAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74077606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 18:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMiXSVAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8F21F000DA;
	Tue, 29 Dec 2026 18:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567730;
	bh=2q58sHnQW1QIfhnlOCQqdnC9+5HQZqKC29V7HDvsf/Y=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=LMiXSVAVSS+PoDTndPWJVyUJCYY7FGG1uinuR9mt5fdqmyhDn8Z12XXA7YJjfHcCB
	 th6bCqijruskeAIFAJGFQnSrhtyqCcE65diZ5Ua2IPPGhUsRNI+UCfDaHosnpmpA2J
	 SlNWE4wQkU6W7I/zIUJZEaIdFcXTsNvgQGCW3Ys3P3GNRBtlDviYOFnkLECX/db0B9
	 hPX3ihcILt9chAjOZJ/5/2MgeRd+qPsR+zf5t+DG9dNutrfrXuMCorHlPEr8SsT6MB
	 V6BdlTOUil9wr79CJ4D9gz5cakUdVUnd32g+0fT/aQHk+dRver4v0LdTXtJx2zK5F1
	 3NTeW9vJsKKVw==
Message-ID: <e4fabd77-19fe-4e9d-bf47-49c3023d990a@kernel.org>
Date: Tue, 29 Dec 2026 19:08:47 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH mptcp-next 1/2] mptcp: sched: fallback to the default
 scheduler
Content-Language: fr
To: Gang Yan <gang.yan@linux.dev>
References: <20261223075540.102789-1-gang.yan@linux.dev>
 <20261223075540.102789-2-gang.yan@linux.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261223075540.102789-2-gang.yan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gang,

On 23/12/2026 08:55, Gang Yan wrote:
> mptcp_init_sched() returns -EBUSY when the module reference on the
> selected scheduler cannot be taken.  The scheduler is looked up without
> taking a reference on it, and the reference is taken later in
> mptcp_init_sched(): in between, a concurrent unregistration of a BPF
> struct_ops scheduler can drop the last reference on it, making a plain
> socket() fail with -EBUSY.

Here, can you also mention the accepted connections?
mptcp_sk_clone_init() calls mptcp_init_sched() as well, but ignores the
error: the new msk then keeps the scheduler of the listener, copied by
sk_clone_lock(), without a reference on it. In other words, this
scheduler can be freed while it is still used.

From what I see in the code, this can only happen if the scheduler has
been unregistered, and if the listener has the last reference on it, and
is closed at the same time. The window is small, but the consequences
are worse than this -EBUSY, and your patch fixes that too.

> Fall back to the default scheduler instead, warning as done for the
> path manager in mptcp_pm_ops_init() -- taking a reference on the
> fallback as well, since mptcp_release_sched() puts it
> unconditionally.  The helper cannot fail anymore: make it void.
> 
> Fixes: 1730b2b2c5a5 ("mptcp: add sched in mptcp_sock")

Can you please remove the "Fixes" tag from both patches? "mptcp-next" is
the right prefix: as you mentioned in August, only the default scheduler
can be used in Linus' tree, and taking a reference on it never fails.
The BPF schedulers are only in the MPTCP tree for the moment, so there
is nothing to fix in the stable versions.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

