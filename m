Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111410;
	b=OFVLFGyN77WiqK2+uu/RGnE4QOOgOQTRtJyxrpxasvGPgU/coTVcUvvMojv/NH0KGImU
	 cMb01WVFihsbimlGfkzmshNV0YmCTAapGZTCYcZ5+yPZTa60q4quPRO5jvREXoG6ZhA9Q
	 HvACuIXmp6IG8iiiPx0qzPWKJaz0WUT6Zz2Qj5rxPHIEc5363R36YDsciVenYwkhgNdvs
	 HFkEdIB2Y0G9Ubym9sTp3ukzusQaLMGbg3RvkeKDeaplpu7PVLJeNRRfLvosoVa/aoQA1
	 OanTu8PJaW/Lj5UcxSB2m4A5VTSfHVwWp+r3/r6ThHr5LU5O6+37MlyrzkCOTMcxFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0N4seEJ4re96xdJMfK3R2xCbfUxpzuoqg+UWbfbzM3M=;
	b=f1gGxgbVuW8I7oW1y2E17lKGXHsMAF1+5iG1deBhS4ZRX+lo4j6/CaQ2Vks126Cr69mj
	 ESimRi5Pvy6L+lwmYUivZJvoghj17x5+n7yRy7LuV7pjredyYSrHyl6AL1pLpjYjIhiEu
	 aScNQqre6pbGpIke/3HDv95zkN5OvhjMWhPraUeUFpN1vKxEwLPl3+r1Upfcm1bIux/NF
	 ULdmJfdZ/XYYnDxeMT9OL7wXV8matZ7UzFwXpLvrCzA4VFzF8pQHrB7/cAtHvAiA5vmqw
	 S0zMl0R/eB+g7igL6mxqdnMHTbJfZavkFQPKYvI9X6vszbEwZ4iyy6jHBsuzlEIwxQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRD0rA9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E795E606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRD0rA9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC211F000D9;
	Thu, 24 Dec 2026 11:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111409;
	bh=0N4seEJ4re96xdJMfK3R2xCbfUxpzuoqg+UWbfbzM3M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bRD0rA9ig7MV+97c98kmJKk0pNNSS2DhirpbT3i6Ut3POmmHdZPLI8Y3rUc1+3Xjk
	 GEOPPXabiiq3ZCKMs7of96p4MyvG31I9piRZJVX/RXVAr6DSnJnPnGSS30boHXqcb/
	 SCL2JCipy3ArK/6yM4CaIB04z9UPBE3D0w684C85qQtOcwprioBPxtWHbpLnkrHMPU
	 7oraA5+Fjrpj4q7XJ3sNaIsZAKz37l3ype7jqjYPUix0Xd5cBCpyxX66a+IeORYC0D
	 ZMjL1Q/KGGJkI2yPth/7ceg7KMlL77LDrmMCnSeSVkDRf6NWogmGraZIQWqw4wfBn0
	 EQu9cQ0T/hLHw==
Message-ID: <sashiko-outbox-287233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 08/19] mptcp: pm: kernel: use
 announced ID for initial addr:port
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-8-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-8-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:23:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: TOCTOU race between announced ID lookup and check on
  MP_JOIN
--

commit 39a9fe741e1656cb0020be3665c718fea38e1454
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: use announced ID for initial addr:port

When an incoming MP_JOIN targets the initial address on a different port
with the in-kernel path manager, this commit looks up the announced ID
for that address and port instead of always returning 0.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 3ee5ee4edc9ba..17b0c8a7efa2b 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -195,6 +195,21 @@ bool mptcp_pm_announced_remove(struct mptcp_sock *ms=
k,
>  	return ret;
>  }
> =20
> +/* Return the ID announced with this specific address and port, 0 if non=
e */
> +static u8 mptcp_pm_announced_get_id(struct mptcp_sock *msk,
> +				    const struct mptcp_addr_info *addr)
> +{
> +	struct mptcp_pm_add_addr *entry;
> +	u8 id;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	entry =3D mptcp_pm_announced_lookup(msk, addr);
> +	id =3D entry ? entry->addr.id : 0;
> +	spin_unlock_bh(&msk->pm.lock);
> +
> +	return id;
> +}
> +
>  bool mptcp_pm_announced_has_ssk(struct mptcp_sock *msk, const struct soc=
k *ssk)
>  {
>  	struct mptcp_pm_add_addr *entry;
> @@ -1062,8 +1077,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, =
struct sock_common *skc)
>  	mptcp_local_address((struct sock_common *)msk, &msk_local);
>  	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
>  	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
> -	    !mptcp_pm_is_userspace(msk))
> +	    !mptcp_pm_is_userspace(msk)) {
> +		/* Could be announced with another port, and so another ID */
> +		if (skc_local.addr.port !=3D msk_local.port)
> +			return mptcp_pm_announced_get_id(msk, &skc_local.addr);
>  		return 0;
> +	}
> =20
>  	skc_local.addr.id =3D 0;
>  	skc_local.flags =3D MPTCP_PM_ADDR_FLAG_IMPLICIT;

[Severity: Medium]
Can subflow_check_req() race with endpoint announcement and accept the
MP_JOIN with local_id 0?

mptcp_pm_nl_add_addr_doit() creates the listening socket before the
endpoint is added to msk->pm.anno_list.  Because
mptcp_pm_announced_get_id() and mptcp_pm_announced_has_ssk() take
msk->pm.lock separately, an incoming MP_JOIN SYN can miss the entry during
ID lookup and then match it during the port check:

CPU0 (MP_JOIN SYN)                CPU1 (PM worker)
subflow_check_req()
  subflow_token_join_request()
    mptcp_pm_get_local_id()
      mptcp_pm_announced_get_id()
        lock(&msk->pm.lock)
        /* not in anno_list */
        unlock(&msk->pm.lock)
    subflow_req->local_id =3D 0
                                  mptcp_pm_announced_alloc()
                                    lock(&msk->pm.lock)
                                    list_add(..., &msk->pm.anno_list)
                                    unlock(&msk->pm.lock)
  mptcp_pm_announced_has_ssk()
    lock(&msk->pm.lock)
    /* finds addr:port, returns true */
    unlock(&msk->pm.lock)         <-- accepted with local_id 0

The subflow is then accepted with local_id 0 instead of the announced ID,
so a later RM_ADDR will not close it on either peer.  The same split-lock
window can also accept a stale ID if the endpoint is removed and re-added
with a new ID between the two locks, since mptcp_pm_announced_has_ssk()
only checks address and port.

Could subflow_check_req() check and fetch the announced ID under a single
msk->pm.lock acquisition, or reject local_id 0 when the port differs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D8
