Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486952;
	b=pCmc58NJ3pNKoLFTUEifjR/I9uagjl59kCpZMAwapAvPyZU1Xfs45btG8SC16zMbIRJA
	 z1zWQ0o7KlUvLjCmxJMT6kpWqBpcP16rFtsElAoKODNaAZlSk7XBjqO8Eb1ado5yt6W3x
	 j1DRGaKFfAYcn5WsstXVw6YcAIJCWmUY6PAP+n52P8mEveLkGskNdXK8kzL5myGhiZDsA
	 qWat4H88CdpBWqhJWhAKrgVKWMYi+MCdAqlgnJ2jPa1mZgHYcqmnZ8v8b3r95kTP7qR6h
	 2K6AZ8GzxkWnP/9NYTTSBy+e06B8CJVc1QWUg4hHNL6CFJZwAOqHYgvubBWLukPUjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A1r7M1Ne+tbP3gdtfBpWZhYSnJmvzk9ZfJhpacm1P9c=;
	b=UipC2Da0s2XJLtPE/12IsehQ0w2UUMttENgFvQvgjBD1VrnHyJV6N20661RDS7zLk7u5
	 k2M42cloG5oPx6n9e51YPqA2c/N0MAhO6cusyg/K+VAbiBm3IlUPM9OwO1IzOWiRS59TO
	 U7EQ91RXa4z6/lub4bA6SDaMG6g74DrylnIWQ89SA1NjAKlwzt9h4aMeUu9zcPCunAXsP
	 KrFbqadcHIkPHkoRxcJPZIU03Ule9kko3kTMOsnZ5w/rKv9iqLCXdKnBhk6RwYGnBVXFC
	 yOJc0FGQ9szq2ORGKactx25H2+O4l5/1fEPJdPsBUzhULn9xVIiC12IMcVLuUbwco/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk02vhQa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0996E606A684
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk02vhQa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C835E1F000DA;
	Mon, 28 Dec 2026 19:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486951;
	bh=A1r7M1Ne+tbP3gdtfBpWZhYSnJmvzk9ZfJhpacm1P9c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fk02vhQaLvexzxFbhHtn8konFfWNYlkfjLzD1ZaLfUt2ClEXhG5B7IwgDUMbR3mvw
	 kf4qADVwOjmYl4GCM2xb7Vto90fwdz904UNEffmTEIgOmJ0XWI+c2mznjm7M/pW/bC
	 bYzBh/740fyizNEDbR/N6OogklRykZCxl8GcFlzB8JdQ+os4/QS0580IRwXPWN6frL
	 eQirJmGET1n/4NAURz59coCoyMe28B1Qf5wL9gl/iCOtdc7hlSSapL61UktZC3LfMX
	 84JKqZeVto1vWrEbzmAaF3tNePnoeauqRCXVzObqezehjj/YyVITiKJn/x/fWtrzvw
	 iwgnYUI1dasHw==
Message-ID: <sashiko-outbox-290788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v4 14/19] mptcp: pm: bound extra_subflows
 admission on userspace PM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-14-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
 <20261228-mptcp-cmason-fixes-extract1-v4-14-de3bfa0879d9@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 19:42:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_can_accept_new_subflow() misses userspace PM
  subflow cap
--

commit 56cf1220ed72f922825af65b604125303e79c322
Author: Tao Cui <cuitao@kylinos.cn>

mptcp: pm: bound extra_subflows admission on userspace PM

This commit caps mptcp_pm_allow_new_subflow() at MPTCP_PM_MAX_EXTRA_SUBFLOWS
(U8_MAX - 1) for userspace PM sockets so that extra_subflows and
mptcpi_subflows_total cannot wrap.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index d23589ba4f949..765a8f579a1f4 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -557,9 +557,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *m=
sk)
>  	if (mptcp_pm_is_userspace(msk)) {
>  		if (mptcp_userspace_pm_active(msk)) {
>  			spin_lock_bh(&pm->lock);
> -			pm->extra_subflows++;
> +			ret =3D pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
> +			if (ret)
> +				pm->extra_subflows++;
>  			spin_unlock_bh(&pm->lock);
> -			return true;
> +			return ret;
>  		}
>  		return false;
>  	}

[Severity: Medium]
Should mptcp_can_accept_new_subflow() in net/mptcp/subflow.c also check
READ_ONCE(msk->pm.extra_subflows) < MPTCP_PM_MAX_EXTRA_SUBFLOWS for userspa=
ce
PM sockets?

Once a userspace PM socket reaches 254 extra subflows,
mptcp_can_accept_new_subflow() still returns true.  Under SYN cookies,
subflow_check_req() stores state in join_entries[] and sends a SYN-ACK
instead of rejecting early, which can evict another pending entry.

On the 3rd ACK, subflow_syn_recv_sock() also runs
subflow_use_different_sport() before mptcp_finish_join() enforces the cap,
skewing MPTCP_MIB_JOINPORTACKRX and MPTCP_MIB_MISMATCHPORTACKRX counters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mptcp-cmas=
on-fixes-extract1-v4-0-de3bfa0879d9@kernel.org?part=3D14
