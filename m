Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422039;
	b=XsyAntsZPxnPOiEXa3JKt+SdsGMz3YKnNP6BWIevyLpMNJFTFWmjMkEhPKlinKn4dcNl
	 5tz0VaJ8hkJLCf7rFSDfOEmYA7MxxXcAjG4RyVtM8ZKlFl7JGAZMzTElekHxerEHlW81w
	 CQy4FpLPNMKPXzFz9NfaZpslPy0BMNS1THjxqvpAS3C4kQPjqQ93GCdfoH3u2t/nSaAzq
	 sKZnqNufSV1/zscwWVlCqq6/2oNMNhFQyMVjnGBzIGplfqTwo+jLWkLC5wxVdvvoQ926t
	 ehZwlAIRQRxX/06VWj34CmNTMn2qAC8uftbjciGdu5SztqcHpBsubHQ1u7nQRg3HSkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qV/s8xs3LwT0odXNUt+nU1OSBdbp0ggU4FBFdLRaVmo=;
	b=zqHA/JhVJeypSkNGIE/mxpXPzoreOqMFrYJCxHyGZLyxs+pSNSKZoGY7/VOC8PJAwGr8
	 cixHFBYQVUcmdR9zjI2H8ewP77NfHD19l0j9QI8kcgrn0vHpk6pt2LHcUi3ZsQ1GdM58p
	 GjuBMmvUuIMJZ1YyYMoc5Fn+B8m7TO+cJM2qlb9gqVdHGDu3Z/BDn8HiqyjNt1GZSdQjs
	 WqvUYMlspK7lZGca9gCCbaNnLuLHJxzDE2e2AYNrp3RNR5yghyvo3Y02GJacXKFDMP3c7
	 cHWWjRLvlsv6PEX7bpZZRg3tXDkUQJ4n25TmqyPEocBIHFzFi7rfOtMj16D27dRl7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHc6ZIrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1166E606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHc6ZIrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF611F00936;
	Wed, 16 Dec 2026 11:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422038;
	bh=qV/s8xs3LwT0odXNUt+nU1OSBdbp0ggU4FBFdLRaVmo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mHc6ZIrfaY75v639Nop2sxqd4GSmJUI2cyVoc+kaEasYR090xR9lC1+4pZQYCV/D+
	 a75DJfAv8UbDcnlquUQnfYjEss0fHlupxhSNbUyDoXkRtVKAYq0IeUhLUtC/qm4+ff
	 GRschro0G/A1JN+TFTL2UsBHzXjlSoRGdZXZd0X1GpX7d0OIp1QfyWmQiF18GrunZN
	 JQ72KciWuOY4L7ZvllUSRr0ovwEXEucNlrk8Gfm5W7PjqKVpOdyenfkIBBhvsLnsal
	 ksGuhTQ4TOsRpoig6vN952s4kg0q3yctMBSug/so9LD4gTA/zVSMaKpoLUp2Q7W2st
	 10dOXfaXyygaA==
Message-ID: <sashiko-outbox-272948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v5 02/12] mptcp: pm: userspace: properly
 handle the ID0 case
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-2-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
 <20261216-mptcp-pm-userspace-id0-case-v5-2-df1a58dd66f9@kernel.org>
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
Date: Wed, 16 Dec 2026 11:53:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: port 0 ID0 entry breaks explicit port matching on
  initial IP
--

commit 1f1bc9f25765331d008c2560f8ef4508eb0cbe8d
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: properly handle the ID0 case

This commit adds the initial subflow's local address (ID 0) to the userspace
PM's local address list when a connection is created, and updates local
address insertion and deletion to handle that pre-populated entry.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f335eef1d2c98..0a61b18507eb3 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -713,6 +723,26 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_=
pm_addr_entry *addr,
>  	return ret;
>  }
> =20
> +/* Add the initial local address (ID0) to the local list: easier that wa=
y */
> +void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct soc=
k *ssk)
> +{
> +	struct mptcp_pm_addr_entry *entry;
> +
> +	entry =3D sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
> +	/* Fine not to handle the ID0 case in memory pressure */
> +	if (!entry)
> +		return;
> +
> +	memset(entry, 0, sizeof(*entry));
> +	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
> +	entry->addr.port =3D 0; /* msk port */

[Severity: Medium]
Does forcing entry->addr.port to 0 here break Netlink commands that pass an
explicit local port for the initial address?

Unlike mptcp_pm_userspace_get_local_id(), mptcp_pm_nl_subflow_create_doit()
passes the user-supplied port directly to
mptcp_userspace_pm_append_new_local_addr(), which compares ports strictly
via mptcp_addresses_equal(..., true).

When userspace creates a subflow with ID 0, the initial IP, and an explicit
non-zero local port (including the initial socket's port), addr_match is
false while id_match is true.  This regression causes the command to fail
with -EINVAL where it previously succeeded.

Conversely, announcing or creating a subflow with the initial IP, the initi=
al
socket's port, and a non-zero ID inserts a second entry that shadows ID 0 in
mptcp_userspace_pm_lookup_addr(), since exact port matches take precedence
over port 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mptcp-pm-u=
serspace-id0-case-v5-0-df1a58dd66f9@kernel.org?part=3D2
