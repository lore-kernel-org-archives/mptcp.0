Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422307;
	b=rsnovRAPezBmjghANZzQu3xPm9vAg/6JxW1B3HSZpz3tyGk4r4Bjm18Au6zpJnkfpxVr
	 tYUbN/FVmPlnXbAo4akTNxfiGd0bsnmKRBslX0jF0hepnSy/ODwcbrh06NICEqpPCcnMh
	 Cmbf1ePa6zgJMjSCWNpIYZJWzOwq2HkfR9nTKlpEMthsJYYOiX156zPPTTc7895bbVgPJ
	 T8bG7TrFHAweOn85eYAT21V0aoE77Dq4fhnR7daw8kezcjyJbkf1rXCzZYYF05rbKiXS2
	 mXuMr0NLcBJCw9KTI0kwQ9LxcaF0TlLQiSu8hi1vMwFOY9PGEU75tvogpss6FuJL0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WoIBdqM0lZXXgUacfJkRs4rVpvDNB2nhYGt/zXy26Ts=;
	b=y/jA0zPZPZ35XQze5gT6xjvd5KvtUUui85nwHTJhGFvwTNHCM/8lbunE0YxsXuQ8z9X4
	 39KNJNldkeRNFU5Pi1zIcjFm9y+DMKu9cNOeCvLmofr1quUZH54RriJR4juUXtFxMQ50F
	 f6PDgp8uI14/VHs8/iswP/xfhmGtRxRKonYxVLvuljps+cTP5huQryB5BgJ7RrSC4RXEy
	 nb2Ac6mst9pYPMTSNA6oLE5oMhM2oQdDaLuUFVBi5MZQ32Lb3cdr8Sjz4oOaq0TmTohn+
	 cH/QzioMylMA17Z0yapHJjdJW8oJj5Ci9VtGsuMF8OOLD6IynewL+61PGKPNGYsJQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kzO42/of";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A803606A321
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzO42/of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA25A1F01567;
	Wed, 16 Dec 2026 11:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422307;
	bh=WoIBdqM0lZXXgUacfJkRs4rVpvDNB2nhYGt/zXy26Ts=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kzO42/ofZrSPOJpjVm4ldgCDrgcwblvVvcS/82DG+0EeS2w/zh2+Al2OHgho0/C5n
	 JVpl+i+Q2PWLchJUEVg1sdha62A8qagfpsiwEsYzlBTccB9+W6puP5pt14Itb4nAbm
	 fIv3ELBsbxM9Cjt3pgPWZyMNjs0bK6BC3qCiO87RyEHNQnjo8uxS7kjp1CA0mklvjQ
	 V9/6U3xH+C3TRUkRCUfOos6IouNzYTRX+8UyRfViszL2zWckuBaZNx/57LMW/P4IFE
	 dPx8v/xxa/9my5KlKI34Nj+p82xK71u1/yCY20zy6mVt/au9PjRaKU02g/Pw1ai0fg
	 SBv0wyJo9SCzw==
Message-ID: <sashiko-outbox-272957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v5 06/12] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-6-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
 <20261216-mptcp-pm-userspace-id0-case-v5-6-df1a58dd66f9@kernel.org>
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
Date: Wed, 16 Dec 2026 11:58:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: pm: spurious RM_ADDR(0) via
  mptcp_pm_has_subflow_saddr()
--

commit 6dcb11a6647f9df790d49508921f84d4f9f55a5b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes the ID 0 special case from mptcp_pm_nl_remove_doit(),
relying on the generic local address list lookup and
mptcp_userspace_pm_remove_addr_entry() instead.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 4811de67b3b13..caaba143f8e40 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
[ ... ]
> @@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, str=
uct genl_info *info)
> =20
>  	sk =3D (struct sock *)msk;
> =20
> -	if (id_val =3D=3D 0) {
> -		err =3D mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -
>  	lock_sock(sk);
> =20
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
Can removing the ID 0 special case send a spurious RM_ADDR for ID 0 when
no active ID 0 subflow exists?

Previously, mptcp_userspace_pm_remove_id_zero_address() checked for a
subflow with subflow->local_id =3D=3D 0.  Now ID 0 goes through
mptcp_userspace_pm_remove_addr_entry() -> mptcp_pm_has_subflow_saddr(),
which iterates msk->conn_list without checking TCP state or local_id.

When msk->first closes, __mptcp_close_ssk() keeps it on msk->conn_list and
__mptcp_subflow_disconnect() resets local_id to -1.  On a bound socket
(SOCK_BINDADDR_LOCK), inet_bhash2_reset_saddr() preserves its source
address, so mptcp_pm_has_subflow_saddr() still matches it.

Similarly, because the ID 0 entry has port 0 while
mptcp_userspace_pm_append_new_local_addr() compares with use_port =3D true,
a non-zero-ID subflow on the initial IP with a non-zero port also matches
mptcp_addresses_equal() and triggers a spurious RM_ADDR(0).

Skipping closed subflows and checking subflow->local_id in
mptcp_pm_has_subflow_saddr() would avoid both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mptcp-pm-u=
serspace-id0-case-v5-0-df1a58dd66f9@kernel.org?part=3D6
