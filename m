Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439699;
	b=liNPSQHnhUP3e2EuWXoiQvvE82V0PGiZcXIpUNIz2kb9JIBbYpmUCJG5gtxy1XTfL6Cc
	 z2h9VcJ7Hj/B4NpAz+9eCnNx9PTTPIZ3/W5Zxbi4ihr/VsgKqJiWIrJZIyDepi1SL1zbL
	 xgl+54GNWojpkuauzfqvoNdA3+EJCq5smvXUOranCdd9uUCQfUMo2zmHSl+GH2VwuNUbF
	 WiSPTfDZAhhaLqrqcgbLVKCPJKRHyXXSfW++SB/UB5NMQMrl9fNnS7mOVabZX1sDVlbk7
	 yZiDMGU6Bp5pPOJ3RjKoCRheGeIWVtqpnCXvqujCPa2eJ90cOyd68c6zrVSydWWHKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aFZ8iZUvf68AoMDxW1gRbrWorEqlOpTP3il5VCBx1Sw=;
	b=gdhUIWOUn0ZOql2h7cS3+wIQFoGjivS5ZJIHHrTjrKcJT1L0K9yUIdCXacyN0a6aK5uo
	 jU1lVr3QHVcXubEEiW05Jt7J7RVhfpaAPkBlsttXjtfOYhl+7kYSlnLTdp4XHp1Ytf5o3
	 tfwATE7c8/fyYQYLNtDq78zpbW1oikd7yBQl0qBzHlgjwx0AwiZITU0eadTLFylgG7n/Z
	 WLIooO9cd1vTZ/93walWWgpOUbWzvj5gRz8toXHciSlVkPo3jNd8ZNo0YPLgOKOr2O1gO
	 uFw366uffGxMVHVYZXkQZoTsIwW9+xRHhh3p/OIG7aY9nsiTJVVMD7TJML449Jwjjtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XugEtgW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBE9606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 16:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XugEtgW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7DAA1F01576;
	Wed, 16 Dec 2026 16:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439699;
	bh=aFZ8iZUvf68AoMDxW1gRbrWorEqlOpTP3il5VCBx1Sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XugEtgW2ZPynSTTsfwq7fGoig92uEuIgmLW2m08FJMdyk8QoYpfCLJL/kxiOVWMrT
	 FsmmncJwUw32oBwkp5YuQlGAVzxZIsNewhK+suQdmMya5M2W8SiQWYVeDhJdCqyZCo
	 uV6C32PsRe/0O+w0NckeN0DBnL4jzolAfmyVxnEmIY1x9qjgkye+18BNdP+wqSDk3t
	 dfv75V9qzA+N2K/Bp0gLBTb+MVyo0Ut0xiB5b4skt00ycYVOO82U3eJf5AktvfkqG8
	 fp8vUFSgy+JJtejWddia6dDi+rHcLEwCk6dX6IjF0c6zbyfoKJPt6yKLVa3ce1+xF4
	 tkoECshj8tbRA==
Message-ID: <sashiko-outbox-273529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 9/9] mptcp: continue the last mapping after a
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-9-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
 <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-9-39063154cdfb@kernel.org>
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
Date: Wed, 16 Dec 2026 16:48:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: stale dsn_base and map_old on partial checksummed
  mapping
- [Low] mptcp: valid infinite mapping reset by stale map_old in
  get_mapping_status()
- [Low] mptcp: 32-bit truncation and unvalidated DSN in
  subflow_update_dsn_base()
--

commit 6b6e5bdd2f6b41fd6da6975b2cb50acc6fa292e8
Author: Chris Mason <mason@kernel.org>

mptcp: continue the last mapping after a fallback

This commit tracks the peer's last DSN-to-SSN offset in dsn_base and the
highest mapping end in dsn_end, so dummy mappings after a fallback continue
from the last valid mapping while mptcp_try_fallback() fails if the last
mapping ended below dsn_end.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 550aed4f2c590..a3136c9965dca 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

[ ... ]

> @@ -1350,6 +1353,10 @@ static inline bool mptcp_try_fallback(struct sock =
*ssk, int fb_mib)
> =20
>  	msk =3D mptcp_sk(sk);
> =20
> +	/* the peer might still be resending old data */
> +	if (subflow->map_old && !__mptcp_check_fallback(msk))
> +		return false;
> +
>  	/* queued old data would be sent without mapping after a fallback */
>  	if (subflow->old_data_pending && !__mptcp_check_fallback(msk))
>  		return false;

[Severity: Low]
Can a stale subflow->map_old reject a valid infinite-mapping fallback here?

If an old-data reinjection ending below subflow->dsn_end sets map_old, and
the peer next sends an infinite mapping for new data after an MP_FAIL,
get_mapping_status() returns MAPPING_INVALID on data_len =3D=3D 0 without
inspecting mpext->data_seq or mpext->subflow_seq.

Because subflow->map_old remains set, mptcp_try_fallback() fails and
subflow_check_data_avail() resets the subflow with MPTCP_RST_EMPTCP and
EBADMSG instead of falling back to TCP.  Updating dsn_base and map_old from
the infinite mapping before returning MAPPING_INVALID would avoid the reset.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 712e23d2d7a52..85695fe00cc38 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -1439,6 +1441,17 @@ static bool mptcp_subflow_fail(struct mptcp_sock *=
msk, struct sock *ssk)
>  	return true;
>  }
> =20
> +/* Fallback: dummy maps go on from the last valid one, unless it is old =
*/
> +static void subflow_update_dsn_base(struct mptcp_subflow_context *subflo=
w)
> +{
> +	u32 end =3D subflow->map_seq + subflow->map_data_len;
> +
> +	subflow->dsn_base =3D subflow->map_seq - subflow->map_subflow_seq + 1;
> +	subflow->map_old =3D before(end, subflow->dsn_end);
> +	if (!subflow->map_old)
> +		subflow->dsn_end =3D end;
> +}

[Severity: Low]
Can a peer-supplied 64-bit or out-of-window DSN poison dsn_end, dsn_base,
and map_old here?

get_mapping_status() accepts any 64-bit mpext->data_seq without receive
window checks.  Truncating map_seq + map_data_len to u32 lets a 64-bit DSN
more than 2^31 bytes behind dsn_end wrap before(end, subflow->dsn_end) to
false, clearing map_old and overwriting dsn_end and dsn_base.

Likewise, an out-of-window future DSN advances dsn_end and overwrites
dsn_base before mptcp_data_queue_ofo() drops the skb, which causes later
in-window mappings to falsely set map_old or an immediate fallback to use
the poisoned dsn_base.

[ ... ]

> @@ -1472,6 +1485,8 @@ static bool subflow_check_data_avail(struct sock *s=
sk)
>  		if (unlikely(!READ_ONCE(msk->can_ack)))
>  			goto fallback;
> =20
> +		subflow_update_dsn_base(subflow);
> +
>  		old_ack =3D READ_ONCE(msk->ack_seq);
>  		ack_seq =3D mptcp_subflow_get_mapped_dsn(subflow);
>  		pr_debug("msk ack_seq=3D%llx subflow ack_seq=3D%llx\n", old_ack,

[Severity: Medium]
Does jumping to no_data on MAPPING_EMPTY leave dsn_base and map_old stale
when a checksummed old-data reinjection spans multiple TCP segments?

In get_mapping_status(), the new mapping is already stored in subflow with
map_valid =3D 1 and SKB_EXT_MPTCP stripped via skb_ext_del() before
validate_data_csum() returns MAPPING_EMPTY for the first segment.
subflow_check_data_avail() then returns before subflow_update_dsn_base().

If TX falls back while that segment waits in ssk->sk_receive_queue (via
mptcp_update_infinite_map() -> mptcp_try_fallback(), e.g. after an MP_FAIL),
mptcp_try_fallback() sees the stale map_old =3D=3D 0 and sets
MPTCP_FALLBACK_DONE.

When the next segment arrives, get_mapping_status() returns MAPPING_DUMMY
and the fallback path gives the queued old-data segment a dummy mapping
from the stale dsn_base, silently delivering duplicate old data as new data
to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-net-mptcp-=
misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org?part=3D9
