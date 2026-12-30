Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657153;
	b=KdtPQLK1ilhyV7xF6pciyyaPLfhFd1fMylB3hOqqVvJ/i8jczR9GXCT4WbBZpGKnWlxN
	 0BPCpwO81P2nqTxWByyBU4XdAYjyglyowC7ISynpUhVVliuw+/pjqIOr8/czYQe6g5K5K
	 iQUWM1kagRgbnV4h0sadTokQAIbWk7CLY6VjFt9z9ompb0YVYJlzEPSZ67kFAFLISojRG
	 sESDvfcnRYQnP5L+2UrbiSz9OLZ36vKqEU2ySXvx324t8bfaBE/oUt53MQd39QWPocirD
	 hlyMVqtngS5EchLeEXCZnkoIVehfpy6pgdQqswvYWf8PlncgJOlUKqowXG9zmZpJXug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NRxf2KPupIn3ukoc8zFOq5/vWr5BbTNygRcVS5qDBeU=;
	b=sbe2CyWsAYOFfQE0kUYOpxE/vCPhtFBIV76F+KQ1GD+ujlDybaUKNMZR7A3tUYbD32ix
	 el1wvcaTBHmAFNzyRitqPg1tFayEWY1ZtdZ4eE2TgEo/kIl7wdB9LwRv1epAAgo/UAp/U
	 MQfLUyAVWEb7IIU0FJuRLpVrgcPXGbgkEajWzggJ9fzi5jlD3/VEabtIYQcnyJZ7TnUYK
	 TKortxa1+hvUdiVnCeQWaNInNa8rCZaswchBWekIy7KUH/SjKXtbwBRt3eunqYaSxTOl/
	 qBvdjxUYrT2kJpQ+ZKfEZRzbJ+yJ+98sp6PXkivAsmbB/w6QMxUm4kGahK3U85zt05Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1ch7Oig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA87F606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1ch7Oig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575C51F000DA;
	Wed, 30 Dec 2026 18:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657153;
	bh=NRxf2KPupIn3ukoc8zFOq5/vWr5BbTNygRcVS5qDBeU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m1ch7OigIvB2+ERUe2BPgiSps0xm8QOMoD547T4jB7MrY4hL8WHhRCuRT6Sy5TMG/
	 Ubv1fNv/R40xIRwtl9PNFyH4CW5VQ2RvPYqSZ644wQRozbjMS4p8VjkpTJOAuRPEDn
	 9RhcwtEmc8jatPblKWBVYTy9msc0QoBR8FYhpoXQlMawOgPbMWTnyeOORsDEObNqrC
	 zicDAXSMik7HvYkuc3zymQ4DFOE+mPyO8nG3dDrQ1AmHFVHL/bl07901rMYyMEN10x
	 cYZP+ZdQktviQ+ihd8MEyeNJGqQx8fLkWoYfZTbfYr1hVFbCKeM8prT8Gx/HHSwIAy
	 VPPpJC1eZYmyw==
Message-ID: <sashiko-outbox-293225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v11 06/21] mptcp: pm: ignore closed subflows
 when removing addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-6-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-6-22f201fcdea3@kernel.org>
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
Date: Wed, 30 Dec 2026 18:59:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() misses closing initial
  subflows
--

commit a6c18e852117d2b41cd28eacca765c8d5a8888f5
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: ignore closed subflows when removing addr

This commit updates mptcp_pm_has_subflow_saddr() to skip subflows in the
TCP_CLOSE state so that removing an unannounced address does not queue an
RM_ADDR for a closed initial subflow still on the subflow list.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 98eeaa3c5e6a3..e67fe5d9b63ed 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -124,6 +124,10 @@ bool mptcp_pm_has_subflow_saddr(const struct mptcp_s=
ock *msk,
>  	mptcp_for_each_subflow(msk, subflow) {
>  		skc =3D (struct sock_common *)mptcp_subflow_tcp_sock(subflow);
> =20
> +		/* The initial subflow stays in the list once closed */
> +		if (inet_sk_state_load((struct sock *)skc) =3D=3D TCP_CLOSE)
> +			continue;
> +
>  		mptcp_local_address(skc, &cur);
>  		if (mptcp_addresses_equal(&cur, saddr, saddr->port))
>  			return true;

[Severity: Medium]
Should this also skip subflows with subflow->closing set?

When the initial subflow is closed gracefully (for example via
MPTCP_PM_CMD_SUBFLOW_DESTROY), __mptcp_close_ssk() sets subflow->closing
and __mptcp_subflow_disconnect() calls tcp_shutdown() instead of
tcp_disconnect().

The socket stays on msk->conn_list in TCP_FIN_WAIT1, TCP_FIN_WAIT2,
TCP_CLOSING, or TCP_LAST_ACK with its source address intact, so this check
still matches it.

Removing that address then queues a stale RM_ADDR; if no active subflow
exists, it stays pending and closes the next subflow using that ID.

Sharing mptcp_subflow_is_closed() from net/mptcp/pm_kernel.c (which checks
subflow->closing || inet_sk_state_load(ssk) =3D=3D TCP_CLOSE) in
net/mptcp/protocol.h would cover both graceful and reset closes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D6
