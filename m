Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020863;
	b=S9xpnbn2JbdAkR6LoOZs3cAY92T4UJDUlyzxAnAOww4iH642oRziLsd5G4ithLTbU6ta
	 E+F7WNKB4UALmPM+J9y8cI51ZuKRHzkLl5jfDhZ5Srgj8lwMZ49nhl4aEFkp5WFEFDGHd
	 VxcLbkdu7IsZPx8SIec6KN6S4USPYVZCzS3oW7Hz33QAboxSeR0lrblBg3qVDX9SYAiFV
	 lpyewe9g6/OD9psKQKB7Dd26Qq8nyrSZZmsuT/qqKA1DcYlc0tv3QW91/X4I2oPLd/rg9
	 pUSv1VP8WTETuVDPgIjns5L8D2U68VQL58wyLDpcfNEUPwgcCeTLYAlZTIeoQ12kzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020863;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O9zmGN+bkVJKMJi7TLJQa2Jg3pyfefwa+k8KXbv4jrg=;
	b=GdZXQt/is79aOMPXXdC3gFUAnnA79he/QOfi2w3uF20ElP0R1Xc2l13CxxgVNrJZGYLq
	 GIot5kkOtzPKuZzqNa14SrmDGN5LKNBjHd6VFifOmoDW8h62HNJwEOo7bSL32hqH+6RYR
	 TnVfIkq2rzRfxjvkmChtECTwyPpGYo1XMHrEsgc5Pb8u/9PLSkKsJg+adsWKy4ChTpk3c
	 TjdnagJwwp7xFuPRmXGQT/AHX8K208Xu//PI2x9kmvGWItHD3g3Xi34v7XMY+Qh4KZhCH
	 ORmoedQVmE/ebEUsAeXeS/1y/DPkDOim6AB7a7vaYERke9Q96kpMinhs6/9UcTQFc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoWajq0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48375606A31A;
	Wed, 23 Dec 2026 10:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoWajq0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A78A1F000DB;
	Wed, 23 Dec 2026 10:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020862;
	bh=O9zmGN+bkVJKMJi7TLJQa2Jg3pyfefwa+k8KXbv4jrg=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=aoWajq0UiYSs8AxEv4J0AcKFGIWTJ9u0wnuwsJocJDADCqHWbW6sesNcBoUwXb7/d
	 6n/8Vwevv3cSQ9Ulwc8fUhaIqExgcNRcOx4DUn3PIDBpBmXP5AHOOtBMBzGC8N4D2j
	 KBJ7ILkoDxX20ByJGqkMejtndwZM5GsASPfaXWqcHZapyn8sOy4AcgICmPZ0hlvJQ/
	 zyl3hzwhLMXMgYK4bmMpNQJeo/YcMP/ZNzq25xVaJWZO4+WSHlCTPqZ40I3Fi6hUWT
	 8cFGpXqwuO41bPHf3IZhEovzCQrMVg+mJXsYIYJQNtUZbOHTnnjgtTaTd4NUIQcQj4
	 c4+ZxYLLErf9Q==
Message-ID: <c69d0943-9241-4ade-9e55-64b8a8a298d4@kernel.org>
Date: Wed, 23 Dec 2026 11:14:20 +0100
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
Subject: Re: [PATCH mptcp-next v7 3/3] mptcp: options: reset parsing in case
 of invalidity
Content-Language: fr
To: sashiko-reviews@lists.linux.dev
References: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
 <20261221-mptcp-mib-inval-opt-v7-3-486072fc1958@kernel.org>
 <sashiko-outbox-282149@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <sashiko-outbox-282149@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 21/12/2026 18:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mptcp: unvalidated and order-dependent DSS with MP_CAPABLE ACK
> --
> 
> commit 50ee06853d4009a90397f128630ca744af7aa7fa
> Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> 
> mptcp: options: reset parsing in case of invalidity
> 
> This commit changes mptcp_parse_option() to return a boolean indicating
> whether an MPTCP option was valid, and updates mptcp_get_options() to clear
> mp_opt->status and stop parsing when an invalid option is found.
> 
>> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
>> index 0243586c541f2..2d7fb820938f7 100644
>> --- a/net/mptcp/options.c
>> +++ b/net/mptcp/options.c
> 
> [ ... ]
> 
>> @@ -485,9 +480,12 @@ void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
>>  				return;
>>  			if (opsize > length)
>>  				return;	/* don't parse partial options */
>> -			if (opcode == TCPOPT_MPTCP)
>> -				mptcp_parse_option(sk, skb, ptr, opsize,
>> -						   mp_opt);
>> +			if (opcode == TCPOPT_MPTCP &&
>> +			    !mptcp_parse_option(sk, skb, ptr, opsize, mp_opt)) {
>> +				/* invalid option, drop previously parsed opt */
>> +				*(u32 *)&mp_opt->status = 0;
>> +				return;
>> +			}
>>  			ptr += opsize - 2;
>>  			length -= opsize;
>>  		}
> 
> [Severity: Low]
> Can a malformed DSS option placed after an MP_CAPABLE ACK bypass
> MPTCP_MIB_OPTINVALID and the mp_opt->status reset here?

Same as for v6: this DSS is ignored, whatever its size, and the reverse
order is not used by valid peers. Not changed.

Regarding Clashiko's comment:

> With this reset, can the result now depend on the order of two options of
> the same subtype?

Yes, but a valid peer never sends such duplicates, and the result is
safe in both cases: not worth more code here. Not changed.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

