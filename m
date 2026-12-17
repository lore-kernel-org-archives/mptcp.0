Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501767;
	b=Ou0tmH2b9enMDD4GD+dXXBrrf7m1FZJ3mRW36CKU70f9e4T/ZVRpqQXOa2Lmo9B9E+5g
	 Wyilmid49mdMDlHl+dKNZGg/K9Z3vFHgxsQ1DAoC9R9g7tmH4Z910MWVc57pq8zz0XIJ8
	 RQEhkQ/L2dxlSsH6PTCCEw16RDujtKkUvMkcOEvd/QtVJcmnR5V/kzWousbjbKyruOrxx
	 CbaJ/Vjp6HLhLQusJOFkugJL6Hxrq55v3wcpHtb4jlhMxWX21O4w0Z9QyPg4yYmY2hsX5
	 YxNusYK3tB5QgXpaf+ejc6LXJKU4cGIJ7SWMw54vQbIK5PrNiruPcVig82O5X1i3T5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501767;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S8tOaUk7achn9ZrDiTvGm0rEA1ZYbTRx3k0qjY2qs6U=;
	b=FWFygE0jZC/ORyR6raHrKHe4ZzOc1gYc9U91/SpEBMmVa6q1d22Chh8IJMhJKWO2Sf43
	 x21QYAyaXsK/FCPBzNOt3CyMGT92QmeiLh6UaaW+nPAlIoqjQLvyHNGKEioAq4HSu+KE/
	 nE/H0HLdwrW6TgXnaKKL0Hfn+oNPMl45Lc1qXjlSule2nh0vfiRWoUjDyDzXmOeGFe7g/
	 zN1j6MOtZ5LAnlwxsgfOBsEULJmguALM4horptxt1Kb/PcF7chcJWUgIKikvFa2lNzUC/
	 c4GrDuF3c6nSeoUwdDfdM/AXRlR0KC6b61FwMPPOtc3d+xnlpbhKRDDLSikOewrTNaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIHRZFMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA11606A32C;
	Thu, 17 Dec 2026 10:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIHRZFMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95D0D1F00936;
	Thu, 17 Dec 2026 10:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501766;
	bh=S8tOaUk7achn9ZrDiTvGm0rEA1ZYbTRx3k0qjY2qs6U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QIHRZFMeBCXLdHXa+6VQNeZrYYhc8lQFkSXXAAkKkgwvz55ep1RMte/aWur+ulF8d
	 sJJO668ORcQ2Z0e/noBWpPjcuZWnzFpY/rudNiQFsd1vr3gu4iwY4DKjLRDjXbaprV
	 2GehKIMQqeCxOqEz1K6aOyRoDUQ2NOskEOluNI1VtQ76zGmRjr3BbL/g8pUX4HmcOr
	 o0M7IoBdHzZ8evGqqcXuaRkkSCGHh+frTIBM8ppDPmext5FJ7gKptZOwPM2rf6lQ/u
	 +D8/HM+tO8s9i5ZMfSD0Lix3no5VScCCeUpeIywl3DiI+BkV5s/kgFy9SfRKodBrt8
	 7rsIaa/hfnPpQ==
Message-ID: <9cf4bab1-774f-4276-9198-a4cb30e66326@kernel.org>
Date: Thu, 17 Dec 2026 11:02:30 +0100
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
Subject: Re: [PATCH net 4/9] mptcp: set SEND_SHUTDOWN on close by an sf error
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, cpaasch@openai.com, fw@strlen.de,
 dmytro@shytyi.net, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 mason@kernel.org, stable@vger.kernel.org
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-4-39063154cdfb@kernel.org>
 <179744128693.3136.14689473162064846215@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179744128693.3136.14689473162064846215@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 16/12/2026 18:14, netdev-bot+sashiko@kernel.org wrote:
>> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
>> index 2e74d4adb9234..2507e865e0f5a 100644
>> --- a/net/mptcp/protocol.c
>> +++ b/net/mptcp/protocol.c
>> @@ -941,9 +941,13 @@ static bool __mptcp_subflow_error_report(struct sock *sk, struct sock *ssk)
>>  	/* a FIN received before still leads to EOF, as with TCP */
>>  	if (sock_flag(ssk, SOCK_DONE) && mptcp_pending_data_fin(sk, NULL))
>>  		sock_set_flag(sk, SOCK_DONE);
>> -	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD))
>> -		mptcp_set_state(sk, ssk_state);
>>  	WRITE_ONCE(sk->sk_err, -err);
>> +	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD)) {
>> +		/* This barrier is coupled with smp_rmb() in mptcp_poll() */
>> +		smp_wmb();
>> +		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
>> +		mptcp_set_state(sk, ssk_state);
>> +	}
>>  
>>  	/* This barrier is coupled with smp_rmb() in mptcp_poll() */
>>  	smp_wmb();
> 
> [Severity: Low]
> This isn't a bug, but the comments on the barrier pairing now disagree
> with each other. The ordering itself looks correct. mptcp_poll() loads
> sk_state and sk_shutdown, then calls smp_rmb(), then reads sk_err. The new
> smp_wmb() pairs with that.

(...)

> Could this use a single barrier, or reword the older comment, and fix the
> mptcp_poll() comment at the same time?

The older barrier now only orders these stores before the wakeup in
sk_error_report(), which already has a full barrier. As mentioned, this
is not a bug: not worth a new version. The mptcp_poll() comment is fixed
by a patch for net-next, already on the MPTCP ML:

https://lore.kernel.org/20261127-mptcp-cmason-fixes-v4-17-3f393ea8c48d@kernel.org

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

