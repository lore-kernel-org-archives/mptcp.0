Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656803;
	b=ppre9ox335+hoZDekxgVSsb9EzoAJ8LzmgldJ5YB0Qh34bmblG1CqMzTfVglmZHDv5TB
	 BwzoZkLUQf/3/O/mzt0NzfgAkquuQV8qjjwZ9vhFF1Ls5fU3vBfnh9pU0Dy/kIOq2jtxL
	 O6wnk+wC4oRUS5ntS1smR0MPDNYxUYSjPp+5O06L4NUUIIZNZQLivQxvuVM5y7yDh1U2y
	 DPAQlN0shcDH8Jz2LEKIGO+McAwo+QNwukv03UcYrtM53TeUXXgHBaWJZJSZpJkQvTYq8
	 a35hBOlVwx8i6X835KtxQW6wISbVNawNEKfsLEPFfWYy2kNXTWh/+fxTzc6MKyBtCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O1npPUozhKODmMOXqzuwuLY+x5Yp6UD4vgylQtu2WDs=;
	b=eCQJXG3gySfSpEkKoSLIt3ZuFgsimRYmlNAn3p6r4zRgfso7hIk7QZ8SSvyG0JT5cOCL
	 aPk/HjWVLrSvL5M/E/FBVj/zU2yjn/0aSB5DuHqMCqSgVUj4p3Kd+NAatPJMDxrmflcPL
	 ziucE57dwfnY+4v8cr+UUjonaxGXeOrvt4v0gXBGSUJm1/sXyt+rY4tXrNIkKDkwOdc47
	 0IjtsdXtpvk+rh9KSvou/+19BNzeCyRnrm1k+Ba2lhRMfXqPsLHCfIrYstkfYie8vt94C
	 4hIIkLiXnznJ+waIsHuKM8DY/7ESZYoZWiX1VU1UPsGCIHsqdEacAxT0eZd2494ZacA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9jAuY7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4751B606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9jAuY7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F701F000DA;
	Wed, 30 Dec 2026 18:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656803;
	bh=O1npPUozhKODmMOXqzuwuLY+x5Yp6UD4vgylQtu2WDs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=V9jAuY7ciloAr0VTkj0REHQSLnpuxgvN/J2IcXKaSY8oCCWvoJ+KhLqOKQPjB1flP
	 BLBZhdwYW2HbVg4IEKWL4zP/h1OoRFQm6ZDu2tGnv0PNlQSUPrhCuaNPYwKQrJLGG6
	 xYaCCBxhImZtwr+mwJ6XJ7N4czheC3jh5ifR7NHEyA3IhXgx0OqZYqof4osBVYBTJI
	 RV1sZhOScpJcVW6Ss7mPSmgxmy5CrmZk63o0dRNylXPhE4w9hQ0vedt3UmQu6F5S6b
	 J+BZI3dTQlkfiaMrxRZ4kE910q8xeHD+0LbJVtJn5Rxusep/sG75Chew7rSF+VL9oj
	 KnGhh+4gd4Uzw==
Message-ID: <sashiko-outbox-293216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net mptcp-next v9 01/13] mptcp: pm: kernel: fix
 ADD_ADDR before fully estab
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-1-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
 <20261230-mptcp-reset-mpj-early-v9-1-1d4dd1835388@kernel.org>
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
Date: Wed, 30 Dec 2026 18:53:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mptcp: deferred ADD_ADDR allows rejected ADD_ADDR to overwrite
  pm.remote
--

commit 5a201bdbfce1ed60bd306a3349ee5fe8781d034d
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: fix ADD_ADDR before fully estab

This commit defers processing MPTCP_PM_ADD_ADDR_RECEIVED in
__mptcp_pm_kernel_worker() until msk->fully_established is set, and
skips endpoint allocation in mptcp_pm_nl_add_addr_received() when the
socket is not fully established.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 15c15718e9821..8cb5c7771eceb 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -1633,8 +1637,13 @@ void __mptcp_pm_kernel_worker(struct mptcp_sock *m=
sk)
>  	struct mptcp_pm_data *pm =3D &msk->pm;
> =20
>  	if (pm->status & BIT(MPTCP_PM_ADD_ADDR_RECEIVED)) {
> -		pm->status &=3D ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
> -		mptcp_pm_nl_add_addr_received(msk);
> +		if (READ_ONCE(msk->fully_established)) {
> +			pm->status &=3D ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
> +			mptcp_pm_nl_add_addr_received(msk);
> +		} else {
> +			/* No subflows possible yet: once fully established */
> +			WRITE_ONCE(pm->work_pending, true);
> +		}
>  	}
>  	if (pm->status & BIT(MPTCP_PM_ESTABLISHED)) {
>  		pm->status &=3D ~BIT(MPTCP_PM_ESTABLISHED);

[Severity: High]
Can a rejected ADD_ADDR overwrite msk->pm.remote while
MPTCP_PM_ADD_ADDR_RECEIVED is deferred here?

Before the connection is fully established, a peer can send an accepted
out-of-order ADD_ADDR (such as id=3D0 matching the initial remote address),
storing it in pm->remote with MPTCP_PM_ADD_ADDR_RECEIVED armed while
MPTCP_ADD_ADDR_ECHO stays clear.

If the peer then sends a rejected out-of-order ADD_ADDR (such as id=3D0 with
a different IP and port) before an in-order packet arrives,
mptcp_pm_add_addr_received() takes the echo-only branch without checking
MPTCP_PM_ADD_ADDR_RECEIVED:

net/mptcp/pm.c:mptcp_pm_add_addr_received() {
	...
	} else if ((addr->id =3D=3D 0 && !mptcp_pm_is_init_remote_addr(msk, addr))=
 ||
		   (addr->id > 0 && !READ_ONCE(pm->accept_addr) &&
		    !mptcp_pm_add_addr_c_flag_case(msk))) {
		mptcp_pm_announce_addr(msk, addr, true);
		mptcp_pm_add_addr_send_ack(msk);
	} else if (mptcp_pm_schedule_work(msk, MPTCP_PM_ADD_ADDR_RECEIVED)) {
		pm->remote =3D *addr;
	...
}

Because MPTCP_ADD_ADDR_ECHO is clear, mptcp_pm_announce_addr() writes
msk->pm.remote =3D *addr, clobbering the deferred address.  Once an in-order
packet sets msk->fully_established, mptcp_pm_nl_add_addr_received() echoes
the rejected address again and connects to it via fill_local_address_any().

This loses the original ADD_ADDR and lets a remote peer trigger outbound
TCP SYN connections to arbitrary same-family targets, bypassing the id=3D0
check, limit_add_addr_accepted=3D0, and limit_extra_subflows=3D0.  Avoid
overwriting pm->remote while MPTCP_PM_ADD_ADDR_RECEIVED is pending.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-rese=
t-mpj-early-v9-0-1d4dd1835388@kernel.org?part=3D1
