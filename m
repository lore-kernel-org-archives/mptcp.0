Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540617;
	b=imSVWj3BapIgC4atDx9ntgAZXZOuQ6hWlWoLvUH9jNtxC28nv53mOzeu/FhRR/3zElrR
	 b7LE8uG6ZeLsqwHsnVYrbYraY8v/pp7iFcQEDMXQz9hZUXyPdyHBaDMI2dD8JQSvQLV1S
	 4MkFM5kgrxsWsVmKb+Yr06K5ObMlAaqYLVHSshtBHfcMSokEZRDi1i+jXcS24QYUnTi3u
	 fwywNiPq9TUWGyks86GmJaDpIA6LkQWXtHGjqFjARBeqp1/xmfM7x3z8MY55xTGLzKqYU
	 tzWrggZxbvtGHWhKBe7HxnHLALSviQDWnmzrUrX4VcJU62i32O2N74FnBM3t7HLvtXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540617;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vxcawpHjFct+oNZpEsd7pf9mlFvpnUdJvSNDZyZSLBk=;
	b=nDqsbMN1Giu8QV3yLpY/xfStoe0OJ2b39geVuEsC4YNEddmpu36fb1y22MuWg9KwAjV8
	 pFqggSfCAHFhpwlZqyTGeQZvTrhFqItg43mKCo0j0U36huC5R2FO/+Ujg7p6Q4YoymQZh
	 PG2b3YPPzIeKJ0lqYS8ZSp3EtCAmiK5cFZYQGdi7SClaiJ4zzSitg3b/ZccTSuTRkwaVx
	 Qjx631Hf+rY2IfV8oK2hPZ/2SqebQcUsKK/ZHxQA6ApIYgaqhjNvKdF5/Qu+Z0thWRnj6
	 SYlM6KUQJZPgqzwNQVQTgoCyVl27U4vbBLpA146X9q/XoeUCRijY7vcOmSKvH9Sw+pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTmzSA1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA48D606A31F;
	Tue, 29 Dec 2026 10:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTmzSA1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33AE61F000DA;
	Tue, 29 Dec 2026 10:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540616;
	bh=vxcawpHjFct+oNZpEsd7pf9mlFvpnUdJvSNDZyZSLBk=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=hTmzSA1VidnUAyIRK/5pGEoGwrJenL7nxWj5jF6Vebmb7e80bAYJJA4zAh1wTE/Qc
	 9rw9IDTADM9p3zcNW3Bzvzz2fTNldLLf2QY/l6t/hkEcWhXwtoXZltQqp5uld+5+4o
	 RtwWBaZI5KRfE4lEc3ZyGX3vOZFpnRX/prwOpuwwB+wTCjmSU/HnxEoxWItDv4COjj
	 GbhUVbC5hEzxxB/EXkJFlLOiqfdru0K1IbUhJY8EsKy80KvO2WrVPgkW2DMLJz8Csj
	 iM8nvyKyTGiyo94z5TmzpfCoD1AGEIMMBC1/zi1H1R3JFmgUQcLQfQFG/YFzXToXrw
	 rc71TJTDwIVZw==
Message-ID: <17146e90-3685-4c75-9d24-dbeb039cd7c6@kernel.org>
Date: Tue, 29 Dec 2026 11:36:52 +0100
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
Subject: Re: [PATCH mptcp-net] mptcp: diag: fix listeners missing from the
 dump
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: martineau@kernel.org, geliang@kernel.org, fw@strlen.de,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261227213640.1851610-1-luciano@lucianonery.dev>
 <3114260e-5e02-4e93-a903-609f318344a9@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <3114260e-5e02-4e93-a903-609f318344a9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Luciano,

On 28/12/2026 19:15, Matthieu Baerts wrote:
> Hi Luciano,
> 
> On 27/12/2026 22:36, Luciano Nery wrote:
>> "ss -Ml" does not show all MPTCP listeners when several of them share a
>> bucket of the listening hash, for example with SO_REUSEPORT. With N
>> listeners on the same address and port:
>>
>>   opened: 1 2 3 8 16
>>   shown:  1 2 2 4 6
> 
> Thank you for the patch. I had almost the same one locally -- see below
> -- but I didn't have time to send it.
> 
>> diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
>> index 62d8f1fa7a40..8382f0c61f80 100644
>> --- a/net/mptcp/mptcp_diag.c
>> +++ b/net/mptcp/mptcp_diag.c
>> @@ -131,7 +131,6 @@ static void mptcp_diag_dump_listeners(struct sk_buff *skb, struct netlink_callba
>>  				return;
>>  			}
>>  			diag_ctx->l_num = num + 1;
> 
> This line can be removed: after a dumped socket, ++num makes num equal
> to l_num, so nothing else is skipped in this bucket. l_num is then
> always overwritten: with num when the message is full, or with 0 at the
> end of the bucket.
> 
> Other than that, the patch looks good to me, I can drop the line above
> when applying the patch if you are OK with that:
> 
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> 
> I suggest applying it in mptcp-next, as a non-urgent fix, following
> netdev rules. I might try to do that tomorrow if there are no other
> comments.
I just applied this patch in our tree (fixes for -next) without the
mentioned line above:

New patches for t/upstream:
- 2593d51d1414: mptcp: diag: fix listeners missing from the dump
- Results: f463f9c48591..0b79676b069c (export)

Tests are now in progress:

- export:
https://github.com/multipath-tcp/mptcp_net-next/commit/1cb4e6d36d3629e28ced13a5e7069e36e44942d3/checks

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

