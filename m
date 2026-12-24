Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111404;
	b=Y8QATgBEYXJjHBPDxQCX6OA9CPshtvc8nn4w9MfyecF2f/XUNdG/t4SJzPb7MceKUw2f
	 Zx6HoQQuXOU/3Tduqxc/u1jQCOzJdBuIjwSHRSEevm0ljEyivSzmctZRPcg1ZUMODNNLN
	 Qr6gKjjHdACo2H3WCXCoBPWquLinJNOJl4/O2TJiI/xaHzC5chIx3MRgtjNljXBKAwcq6
	 Gij5+CkudkPr1TpI+ayqMqEITagxdkfHFPekHUUNycBLfSjSaf1ovRxMoFI7gYUgMVUlu
	 R/yCHhiey6GekXJKaqngaHl/8pUxsB6wJqwfJrmf/7MAQA0+PzOwYlcZWBwvedkibQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v7F9oILedK59lClrWosoU34lE4zUM4irB5E5lB6KpkU=;
	b=ewhIk7s0pn0EUJEtKbss2YecyUbmi46IzRpDexMY0++aY+5Bx2GpVi+TYaYLNR69Jmu6
	 mJgiSW4vsOBc3lsaj5R9ywOmIaXIXcD7dabWWC4b4M7ABTrq6NEA+QvZh4fnR8ovnWsMQ
	 vs9imOpyl+EITnbpVpptoeLpBGQgXZFA5jlFV5bpcHNSnl2D72IZYaY2Gzw0eHbFL+tfq
	 xaoWS9u0YSDwpSiS3pTBkxadHn7Ip9r4WbJA4IokvKvSEF/qcVgNcfRk7FAlxkrvhIr0w
	 he2VzdwqcoGiper3ZoESpCYFEZ8zqeFGnTP0i9bhcNDNmUSIvgYXZ1OzfwwGW3Ka3NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLmMmXfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D75606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLmMmXfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0681F000D9;
	Thu, 24 Dec 2026 11:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111403;
	bh=v7F9oILedK59lClrWosoU34lE4zUM4irB5E5lB6KpkU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GLmMmXfgMW/jOzvPGQzq+0CWyOKPinX+t2NAR4cOy3/06f4nsy+BTVCEo8HMUooWW
	 /jOmsJGpISwFUveFdxxwzAuhWYNXisVGpuGS47nWHITYkgIvHDovYoxLAFi8IakOu/
	 /+oJIN9UAP7WJ/0pc3Z4Lf02ESSfNaVPYUjM62oWosoq3wh72TRsoHGGrxL2Oj0X+r
	 OlQeX2ESSrp1nY6iIhofrrgLQSwk1Y8w4xBjXCMUKijTgEJRGjlCiNAP7yUoVkWohr
	 GijNKHpVRQKjHZ7DuiWOXgI4f76pfIy3APepTawNt3/vRKffcFGH1kmHrXm2/+MQuG
	 nKZ/2LKOEky2Q==
Message-ID: <sashiko-outbox-287232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v9 07/19] mptcp: pm: userspace: allow
 announcing ID0 addr
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-7-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-7-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:23:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_pm_userspace_get_local_id() ignores add_id0
  failure and races
--

commit 6a2b512bc4e784e75d29a4009242b44802d1730e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: allow announcing ID0 addr

This commit allows MPTCP_PM_CMD_ANNOUNCE to announce an address with ID0
when MPTCP_PM_ADDR_ATTR_ID is explicitly provided and no port is set.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index e9b945f3d8574..3fd0eb96e2018 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -247,7 +247,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, s=
truct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
> =20
> -	if (addr_val.addr.id =3D=3D 0) {
> +	/* The ID0 has to be explicitly set, and its entry has no port */
> +	if (addr_val.addr.id =3D=3D 0 &&
> +	    (addr_val.addr.port ||
> +	     !nla_find_nested(addr, MPTCP_PM_ADDR_ATTR_ID))) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
>  		err =3D -EINVAL;
>  		goto announce_err;

[Severity: Medium]
Can announcing a different IP under ID0 cause
mptcp_pm_userspace_get_local_id() to collide on ID0 for subflows on the
initial local IP?

If userspace removes the initial ID0 entry (IP_A) and announces another IP
(IP_B) under ID0, userspace_pm_local_addr_list holds {id=3D0, IP_B} while
msk's local address is still IP_A.  When an incoming MP_JOIN arrives on IP_A
(subflow_token_join_request() -> mptcp_pm_get_local_id() ->
mptcp_pm_userspace_get_local_id()), the list lookup misses and hits:

net/mptcp/pm_userspace.c:mptcp_pm_userspace_get_local_id() {
	...
	/* Initial address used again after having been removed: same ID */
	mptcp_local_address((struct sock_common *)msk, &msk_local);
	if (mptcp_addresses_equal(&msk_local, &skc->addr, false)) {
		mptcp_pm_userspace_add_id0(msk, (struct sock *)msk);
		return 0;
	}
	...
}

mptcp_pm_userspace_add_id0() ignores the -EINVAL returned by
mptcp_userspace_pm_append_new_local_addr() when ID0 is already bound to
IP_B, so mptcp_pm_userspace_get_local_id() still returns 0.  Two distinct
IPs then share ID0 on the wire, IP_A stays untracked in
userspace_pm_local_addr_list, and MPTCP_PM_CMD_REMOVE for ID0 tears down
subflows on both IPs.

Because msk->pm.lock is dropped between mptcp_userspace_pm_lookup_addr() and
mptcp_pm_userspace_add_id0(), a concurrent announce or subflow_create can
insert IP_A under another ID and mptcp_pm_userspace_get_local_id() still
returns 0.

Discarding -ENOMEM or MPTCP_PM_DESTROYING from
mptcp_userspace_pm_append_new_local_addr() similarly assigns local_id 0
without adding a list entry.

Propagating the error from mptcp_pm_userspace_add_id0() would let
mptcp_pm_userspace_get_local_id() fall back to allocating a free ID or
return the failure instead of unconditionally returning 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D7
