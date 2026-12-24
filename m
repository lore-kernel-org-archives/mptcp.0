Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111363;
	b=qFUEqLSgDORmaHw3NMJQuojQAQlWy1TV3RkA+LvI85C2ed833l/j6mb09m4KX+lhfExZ
	 8vdG/KQNABKdfDjdsBSW2vpANkcrqWdfXETxm2y65Z+Kq/4pruXTe7A5w+DEl8u5/jCw3
	 +et/WV9dIuMAj+BmTUUf7snvkDrh6maLStZic3Utb71Nrezrh3LUtztNe6N7JjzYCeXkI
	 rgg7s+T9Xzd5cx8bAnR6eXBDQ4GhF4MUUwCIH+lFR+1+eoP6SGUV6c5fzCkIfcELu0ysz
	 jybgpCdKS1m2AHGuvlDoSGc+efRw/Q7/CcgndNOStPTctP1ivtH4RLoktqMbbUQR6uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Aj1ge8SuRN0yxLmTfHqehj42r4Y5E8NM+Tyu7bwmx+Y=;
	b=rcBRM35y6lplbw17wvVKvviVS97VWHdjSRnjFJYOBYBgd6sSFUXGiG6/zbap8fo3oRVO
	 FfOLXOy05E8d+Y1zTjs0ddfWBLs9cfKAhYLz5NlBqUf2UlKcDZr6EEhCbEqU7h5p0ZGyB
	 Hfn6wuyI1lyejtiZSZABXPoD0KPu6+2jNye1TZ4ef4IK5paWAfzcra2ZjEbUoOZnXjTow
	 bUW7wLr/XcVLtdnnUkpG+Se61gUZudrM5NbbgBjaFRZGMcCzFtBBrAunID7vOcGe5kq1Q
	 pxnNaOvgZLou8k+wbPrzl2ZCbrniM0oJehLdnQfJ9p8CMObTXkDLcgIFRh92HC5wt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/vUijQ4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E190E606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/vUijQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E5B1F000D9;
	Thu, 24 Dec 2026 11:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111362;
	bh=Aj1ge8SuRN0yxLmTfHqehj42r4Y5E8NM+Tyu7bwmx+Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M/vUijQ4KQu8G8W3a0Rl32tUr4E9LcQZuEqd/geD4PGm1E5SS5XNewMETv3DekEp5
	 xrYF/OISSLFllSSC9Q8dbXsRNPlxzUY2wuzVeVi52BGX9lqGVZqsqqWwvdhAYJwyYp
	 fWPT0IW0vGyfWmrXEWj+7sm/qvzHMi+pKPNbyZX7jtYGobCy9uaxdPSbXLWPwc1Gr8
	 qMQ6OjZy+Ls/XbAny+22fPkWb0jYWSt60auAvrgROCSFB8p4dyvh/H2w8aRbM5u3SY
	 Rj+oyYz+rqmq0m/M4Zp/2Q1qrpgROCB3Tf62Y3SDbQ98YlG9HFQo6tAvZ9Zhn3Hjgi
	 2YUlrS2x/MoUQ==
Message-ID: <sashiko-outbox-287230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 12/19] mptcp: pm: count
 re-announced addr only once
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-12-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-12-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:22:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: u8 wrap-around of add_addr_signaled in
  mptcp_pm_announced_alloc()
--

commit 6e04c839b70a6d3586d79e66ba37864067a48126
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: count re-announced addr only once

This commit moves the increment of msk->pm.add_addr_signaled into
mptcp_pm_announced_alloc() so that re-announcing an already announced
address via the userspace PM does not increment the counter again.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 17b0c8a7efa2b..5381bb6d9209b 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -470,6 +470,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
>  		return false;
> =20
>  	list_add(&add_entry->list, &msk->pm.anno_list);
> +	msk->pm.add_addr_signaled++;
> =20
>  	add_entry->addr =3D *addr;
>  	add_entry->sock =3D msk;

[Severity: Low]
Can msk->pm.add_addr_signaled wrap to 0 when all 256 address IDs are
announced?

msk->pm.add_addr_signaled is a u8, and mptcp_pm_nl_announce_doit() allows
announcing ID 0 alongside IDs 1 through 255.  When a userspace PM announces
256 distinct addresses simultaneously, add_addr_signaled wraps from 255 to =
0,
causing mptcp_diag_fill_info() to report mptcpi_add_addr_signal as 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D12
