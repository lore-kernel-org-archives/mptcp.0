Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953349;
	b=oaM7G6HkdtVBrwjsZrl71AzlTiS/RnST/CMegVkCMfTUf4PMRV6uJbKGIbEEiac+0uPL
	 ICva4/Spf1xb7IYzpeFs2LVZ5a1cFPPn7lZknK1qWaYMl3eJ3NVmUqKwy17yshEZseV54
	 J62tOAAaHKdKlVfMKWFcsLFEhZB1D9kTx+HM42eTY5DQKc8VTwaRvCL33tjMd5/kcJU/U
	 mR5X6NqfqIW9nnE+tHdjgyVN0lEwtcY1akN+qdt4Ie4QnYzKK/eU5Qhem8cDPAgwCHaQ7
	 yk93p8SWnwgCHsePcM0RaKpdJWSZAJ3mwu8JslWBakOq/Icxz42u7OdZC8nVXyAu8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sIv8sPfhU7hQrIjIu7ruvbTUqNXV3utRGfcxuxiBFbM=;
	b=CHNipfdsyVElakYFCCWWMVOerUDiFREHt7B17btGAYBGynW7pthX0dkwprzwvFrheZtk
	 0KR+8uMLSfam476/XPaAhz64lMBotfE5lU9y3pg1GQbfoUfU5K943vIlgsti/Mpe8wa9n
	 +B10uPj+UO75jDIz4FsSewiOqfwLV5musgdTFCS8XosFPqA6upskzSQJHrd6ihsVLj2CI
	 HlZ/LFXe8UMSnoIBNP93n4f2snM2X8f4zm1JYdi4v38UZEh7FgWRJD5jgSNwj5yh722Vp
	 M10nhPra/+9uwt1MQRkcxXUHYEkvf3UQUcKqx1uy/FXcwm6GXfW9IAJ/+nFTqFzorTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWqGcoRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60D8606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWqGcoRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310EF1F000D9;
	Tue, 22 Dec 2026 15:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953349;
	bh=sIv8sPfhU7hQrIjIu7ruvbTUqNXV3utRGfcxuxiBFbM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZWqGcoRb3XP/tzEBB6RkjEEvhYzjWonuhyBcxskGYPsJbUDlZuf2cGeFAQiRboBbC
	 gTO8YZWAlkomSzICKH9q+cHHbePsfJV63555kdZ20so4aiSmU3wKIfETYmugT85sfK
	 yfJKIus8vSwV8/Wt0YJbYe53z46A9jGR6hMUiHgHZLn1yzYpwZch037WETFeW6v819
	 zMEwXq5U7qxEXQssdbtHelTU7kp28CLRfrXEzEA34GrQQ76dv33LEoHn1HK87TuKpB
	 XVqdHf4ZwJ0eVpdC3jez3L+F5tttP9h2mHj2FFtLFgbZIs3WWziuDelhFEgNLBYLOK
	 k2r1yJGzs7jMA==
Message-ID: <sashiko-outbox-284530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v8 10/16] mptcp: pm: count
 re-announced addr only once
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-10-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
 <20261222-mptcp-pm-userspace-id0-case-v8-10-4fe2ae8655ec@kernel.org>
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
Date: Tue, 22 Dec 2026 15:29:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: u8 wraparound of add_addr_signaled in
  mptcp_pm_announced_alloc()
--

commit 5067f6cf691961d23ba665a75c1454ce08efa6a0
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: count re-announced addr only once

This commit moves the increment of msk->pm.add_addr_signaled into
mptcp_pm_announced_alloc() so that re-announcing an already announced
address with the userspace PM only increments the counter once.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index da92e8add6898..d94421739f568 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -459,6 +459,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
>  		return false;
> =20
>  	list_add(&add_entry->list, &msk->pm.anno_list);
> +	msk->pm.add_addr_signaled++;

[Severity: Low]
Can msk->pm.add_addr_signaled wrap around from 255 to 0 here?

add_addr_signaled is a u8 in struct mptcp_pm_data and is incremented for
every new anno_list entry, including ID 0.  Since commit "mptcp: pm:
userspace: allow announcing ID0 addr" lets mptcp_pm_nl_announce_doit()
announce ID 0 alongside IDs 1..255, 256 entries can be active at once.

Announcing the 256th address wraps add_addr_signaled to 0, causing
mptcp_diag_fill_info() to report mptcpi_add_addr_signal as 0 while 256
addresses are announced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-pm-u=
serspace-id0-case-v8-0-4fe2ae8655ec@kernel.org?part=3D10
