Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568373;
	b=C8cf2WKFxTp3J+5Ly8wVeDvZGex3CIh8tAEuR1YRIS3q9g5EevG6QdeNdYfRjWJlTwDE
	 pK5kjjv/AuvSPc8qkqZXViVzNWQxw7HYU19V8XDdRebzqM403X6Jl1PhMgNLlN1Qviszm
	 QMa3OW7Bv/9moSm+faKYqXKli5On1dIOciwTh9eKJbfxDL/qByO1ArP2NbuiZE+YDD0KS
	 kmZkyJSVbyo4DKnzVS5J8RfpcqJoMW6N+EZAgaBjidQsCi8nZzi3b7gncasSIgiejR4BC
	 wrdu5Oq+rysbrDYGyy7HzznEp9fbT72tVnr9veUYbe9N+3m0+URmtRMPtpcK6UFjPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568373;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8HYEwDjK9nNGHJ/N8MCW54pb7ygffO0Ou3rsNYUUElQ=;
	b=ifXzh2jWakrNFaPvLx3E5QwLBja4RT77zrJqZKdL4w7fWesB3sNsrS5WvpBA1hm/hJiQ
	 Qqj0D5N7uCuUo2Rm0YSSj5qLrV+Y1hBSQXIiEUJbS5DUj/WVjk4zqBunDtMRQluFNNZdw
	 WgJX5z0D5Nehb/x7kFZn1hK9AFfMm05EnPr1ycs+MTgX4BX64re8gAwUkvJSsJY0GusiJ
	 UO6u5PwEe7xEtIo5cZg0fi6uwaNZ/8UE3h99pnJJT8bG2SmVEwGTjt4F/W3isvYwkbGKP
	 JY8NnuLsQduiCb4/ck0073oL9wN2vGAIqiD87WUdjhDUxnbtvr8utwA2q3DeP8GlIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQy0Cium;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351FF606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 18:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQy0Cium
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C271F000D9;
	Tue, 29 Dec 2026 18:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568373;
	bh=8HYEwDjK9nNGHJ/N8MCW54pb7ygffO0Ou3rsNYUUElQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MQy0CiumbKpFOWMjtGBe/i9dVPxD5b55UXRaUzmBO+UQIGE2w+iOLELs0zLl7ZKtw
	 VUe9TxtDMCJ4KecWq+qX4twzIXSt4NlqZB6n24Th5NgrXZA3NnfFYF4LvX1nqyoLuH
	 MlAk6SN0mhnZX11CnNJWn99Zbb6xE9AL6kD+gUzAOfp9Ta4/zHle36ar/KPFKUslPp
	 2epFkQKyhk23JuyBAyOScsUobrrKmuyBGB3/COA19qqviem+QrIa00SeaGvmC45Geq
	 r/WjybXmtcDoW/MomVAdNMQhRbhTqNaYMrgQUdQewE/Ebi7Kz8zWcAbv/tZO5t/fT6
	 m8mkR+yVnQohA==
Message-ID: <a9527380-7cf6-4bc3-8990-2e823ad08ecd@kernel.org>
Date: Tue, 29 Dec 2026 19:19:29 +0100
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
Subject: Re: [PATCH mptcp-net v3] mptcp: protect listener backlog reads in
 diagnostics
Content-Language: fr
To: Cen Zhang <zzzccc427@gmail.com>
Cc: martineau@kernel.org, geliang@kernel.org, mptcp@lists.linux.dev,
 gang.yan@linux.dev, baijiaju1990@gmail.com, jjzuming@gmail.com
References: <pm-mptcp-objects-candidate-0066-v6-36c93fb39222b9c59043@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <pm-mptcp-objects-candidate-0066-v6-36c93fb39222b9c59043@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Cen,

(-Cc Eric)

On 29/10/2026 07:45, Cen Zhang wrote:
> mptcp_diag_get_info() reports the accept queue of a listening MPTCP
> socket by reading msk->first. The token based dump and the exact token
> query only hold a reference on the MPTCP socket, which pins neither the
> first subflow nor the listener hash bucket, and __mptcp_close_ssk()
> drops the last reference on the first subflow before clearing
> msk->first.

Thank you for the v3, and for your patience!

The code looks good to me: I can reproduce the use-after-free but only
with delays added to widen the race window, and both changes are needed
to fix it. I only have comments about the commit message and the comment
in the code.

> An application can disconnect a connected MPTCP socket with AF_UNSPEC,
> which removes the token but retains the first subflow, listen on it
> again and close it. A dump that obtained the MPTCP socket before the
> disconnect then reads the backlog of a freed TCP listener:

(Note: this listen() is now refused with EINVAL, since commit
8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash and
lhash2."). The 7.2.0-rc5 based kernel used for your report doesn't have
this commit.)

(...)

> Assisted-by: LLM

As Gang said, this tag can be dropped: it has been removed from the
documentation, and checkpatch.pl now complains about it.

But the commit message has to say how the issue was discovered, and if
the kernel had to be modified to reproduce it, e.g. by adding delays
[1]. Can you please tell me how you found it, and how you got this KASAN
report? (i.e. with or without added delays?)

[1] https://docs.kernel.org/process/maintainer-netdev.html#bug-fixes

(...)

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 4335eb8f9f2d..efc6d4db5bbc 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2720,11 +2720,14 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
>  	__mptcp_subflow_error_report(sk, ssk);
>  	release_sock(ssk);
>  
> -	sock_put(ssk);
> -
> +	/* the diag code reads msk->first under RCU only: clear it before
> +	 * dropping the reference that keeps the subflow alive
> +	 */

Gang suggested dropping this comment. I would prefer to keep it, because
the order matters, and nothing else here says so. But one line is
enough, e.g.:

  /* read under RCU by diag: clear it before dropping the reference */


No need to send a v4: once I have your answer, I can do all these
modifications when applying the patch, if you are OK with that.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

