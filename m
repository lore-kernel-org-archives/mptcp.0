Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879564;
	b=k05FC7+lY1ujIEC6Eo02Ult5POI+Wh+eBZeUjlZr83IsxFGT4LdqW3EKRTCcNTr3vpgk
	 06PhwH4KJKtOdsQfZ+fdcCKu9AZLq0/ZSSnB6gO/iasttNAO/UdXnqXpMPBRlojbI+fRR
	 BrVw/XSwMhByccEgmKsrTTyUCqUPaoVqwGuHjO62oF53lAtO3tVjpzn5xpUY5FmHbsy0v
	 Udxf1xjtk6ja4dttK+TwkUI+B77qRhqNeXooPCwYemPmfeWGAW9zryNVV4bOrJf5CdYZc
	 B5F1pd7awgtenhDWxrSMVAlvGmHz2ROWwXMmnRRlf+cPt44QEY7XL6Nzk9s4gFpPb0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879564;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EfKHF88jEGvbkb5WTTBtr7tAQsMYAw4uKbvVmq4P28w=;
	b=w1x8zRem17W2mBQ4bBirVHidz4+UoSy6r86G8EYFoC2GUYw2ulqFlkUlUdUkFHpE4tCK
	 m+pwMjTwgYhNSYFJH9IfVoTIIKY8wju7AxsDHC63sxWWvnQgCDOpTZ6x+J88fUwdM6Lwy
	 qyfTUposhHHDne92WAjcm/OSYVba8a+jKoTO0lL9jn9RQVVWyKOCiGBxevPdVj0W4UcH1
	 fxjku9OMVvSG8fvWoy9Ee+qiM2fTvqSjcqtuy6On7rbKs0RJyFaV76QFBHEoXvOhf3H9Y
	 wnEwUtcJThriQGlRa4H/GNjNdwBfnY29ybre35roVU9aaPG3jPoHm2cddXnJ+9Z4qOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7Z2tXE4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D68606AF3F
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7Z2tXE4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC2A1F000DE;
	Mon, 21 Dec 2026 18:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879563;
	bh=EfKHF88jEGvbkb5WTTBtr7tAQsMYAw4uKbvVmq4P28w=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=a7Z2tXE4p9WO8HBtGtb6RvC4pjLWwgl23d16Y8xiGhKhXrPrOQgv+KGHi9JOQq6i4
	 jAx4wJ4lOyeW9JhlTCPQp2QFzQvFjUZiBJG224cPbzEoLcUtT1ExseCrpkE94D/1Zb
	 h9rdklYKwp87YhqW5bT6j2z/JK84Bb2QNuEq9U/sYfqDdl/fPnRdU6CXk+ryoWeX3f
	 bHkR72lkbj0MbMbindnYYlau/FUxIfY0lwbw+flwRt7iwYjyhmvMEoE3yBmDgS9LSW
	 B4ekxG7VhKMbYXOOeQ5YfzxxeAvmvEMAgeP/eDGCm2fWcwXtBNeeVNUbzcLFTZEI39
	 ouFIFJFOEzVeg==
Message-ID: <ad2e1723-4323-4c73-8c51-59b1750d8178@kernel.org>
Date: Mon, 21 Dec 2026 19:59:20 +0100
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
Subject: Re: [PATCH mptcp-net v2] mptcp: pm: ADD_ADDR rtx: always stop the
 timer before freeing
Content-Language: fr
To: Albert Ebbensgard <alb@metnir.com>
References: <20261221-mptcp-pm-add-addr-timer-done-v2-1-bfd747eefb53@metnir.com>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261221-mptcp-pm-add-addr-timer-done-v2-1-bfd747eefb53@metnir.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Albert,

On 21/12/2026 19:20, Albert Ebbensgard via B4 Relay wrote:
> mptcp_pm_free_announced_list() does not call sk_stop_timer_sync() for
> an entry whose timer handler has set entry->timer_done. The flag was
> added so that the handler's final sock_put() cannot end up waiting for
> its own timer.

This looks good to me.

Exceptionally, because the MPTCP "Fixes" queue is large with more
coming, and this fix is small and mostly removing code) do you mind
sending this patch directly to netdev (b4 prep --auto-to-cc) with the
"net" prefix (b4 prep --set-prefixes net)?

Probably best to do it after the validation from our CI, so in min ~1h:

https://github.com/multipath-tcp/mptcp_net-next/actions/runs/50873941192

(...)

> Fixes: b7b9a4615697 ("mptcp: pm: ADD_ADDR rtx: free sk if last")
> Cc: stable@vger.kernel.org # v6.1+

(Note: no need to add this tag "# v6.1+", previous versions are EoL anyway)

(...)

> v1 kept timer_done and set it under pm.lock, only when the timer was
> not pending. If there is a reason to keep the flag here that I missed,
> I can go back to that.

No, it is better without it: this flag has not been needed since commit
30e51b923e43 ("mptcp: fix unreleased socket in accept queue"), which
removed mptcp_sock_destruct() (and this commit could be mentioned in the
commit message).

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

