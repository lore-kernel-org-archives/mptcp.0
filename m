Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571402;
	b=nPiibKCa3V6NscRdCnq05RjYrb68KD1hsqpJkM42GnLsuqbOC82cYYlPfXnMsjkhVgUP
	 d7o/i07iIP5GEg6eD0o6aRyKgLHKr0gWBmRVCqj56yoftKgQb9sQxfgFxozpzSfcvkvhE
	 GtBA3aggADp1ub9NvA56BNGtg7R5ib+4SjBOMffB3dJaLK1N2zDmSy2Ncnji9cUGrW7JF
	 hjoTKN6UYAGD+ttlqpJtPF6wnulsw3phR0RjAQxbBtJNvoSl+WcesyQssu3zUcpQLK/wZ
	 kzW2NbVII8h3V2iRhQ2vxurkbZ75Z8tau4gjicEAPSlAYbNirBkY71oU2aVrcxhSULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eEzIwfnnAyo0B1TZmi8NtSiNTn2JV4dSyLswSyH/1q0=;
	b=gxwavuzcjidwmXziznVwS/0rTcXtPJxfmELTZVAK//o/Ye56hzAePv7v57tWm0TrvBf4
	 THm0+G8nrX8Ohfys6vww7v8w4TrkVuAZHlgnSbIL6XRkyqrZC9DH3qFm5IMjndEXAw06T
	 LiqcEQZ8WUUxknc77m2SaGOdi4mIA2eMZU/OLzbcIwUOYabqkzIesMp/Ac6a0qHyReRsm
	 FzmaUqDqHvN9KYtYuPRmrjXjVC2JghuKdIT9idgCXRjzcjBV69MzWIP0A4gPP9MwSJ2d7
	 F0P2yn3QCgoUDdEBwDa0jhOoGeD0r3taFmkmWHBILAQ8awpoSDPEmdFSLeP+oaKzzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4It9Wu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E70606A31D;
	Fri, 18 Dec 2026 05:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4It9Wu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3DE1F000D9;
	Fri, 18 Dec 2026 05:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571402;
	bh=eEzIwfnnAyo0B1TZmi8NtSiNTn2JV4dSyLswSyH/1q0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h4It9Wu62B8uSURXQ81pBnbc4r2YRttr7O6TKLqZBtZ6VsEc+c19TGbOiSSM8cOyV
	 aps8tWdTCNvLmNrqJ/fNPiikGwjPNqC/YAXn668c9CRWJBi3tb9YJyEuvsID82qgZu
	 7q9suXULCQMWahoz5PPmAWJ2fPfUQbd+NZQWMBgIgRMvZRJTAhxX+Hw9KuI3g8hu0f
	 Ps6aZ0/ncZeai1nxUKExuryg9hwhSz0PFZ4wtraIYYDJoEIYD3509SrCZfJfTYB4io
	 81si7BAk+PNvayoTkGnrko1MzvF/Aglbstf724NqxbtbHxOzsNtj07ZGHVkaEIwgAZ
	 eH50znBZPsRgA==
Message-ID: <sashiko-outbox-276761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback
 in bpf_sk_assign_tcp_reqsk()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, mptcp@lists.linux.dev
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217052255.182931-1-jiayuan.chen@linux.dev>
References: <20261217052255.182931-1-jiayuan.chen@linux.dev>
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
Date: Fri, 18 Dec 2026 05:23:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: missing sk_is_tcp() check in bpf_sk_assign_tcp_reqsk()
--

commit bc009a6aaf90d80976d4ff212c7590b68cb3addf
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpf: tcp: Support MPTCP listener fallback in bpf_sk_assign_tcp_reqsk()

This commit allows bpf_sk_assign_tcp_reqsk() to accept MPTCP listeners and
fall back to TCP, while rejecting in-kernel PM listeners via a new
mptcp_subflow_pm_listener() helper.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26d..a12d51aba9f34 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -12710,8 +12710,11 @@ __bpf_kfunc int bpf_sk_assign_tcp_reqsk(struct _=
_sk_buff *s, struct sock *sk,
>  		return -EINVAL;
>  	}
> =20
> -	if (sk->sk_type !=3D SOCK_STREAM || sk->sk_state !=3D TCP_LISTEN ||
> -	    sk_is_mptcp(sk))
> +	if (sk->sk_type !=3D SOCK_STREAM || sk->sk_state !=3D TCP_LISTEN)
> +		return -EINVAL;
> +
> +	/* PM listener is only for MP_JOIN */
> +	if (sk_is_mptcp(sk) && mptcp_subflow_pm_listener(sk))
>  		return -EINVAL;
> =20
>  	if (attrs->mss < min_mss)

[Severity: High]
Can a TC BPF program pass a listening struct mptcp_sock here and trigger a
NULL pointer dereference in mptcp_subflow_pm_listener()?

A TC program can look up a listening subflow with bpf_skc_lookup_tcp() and
convert it with bpf_skc_to_mptcp_sock().  Because struct mptcp_sock embeds
struct sock at offset 0, the verifier accepts it as sk, and a listening
mptcp_sock has sk_type =3D=3D SOCK_STREAM and sk_state =3D=3D TCP_LISTEN.

Without a sk_is_tcp(sk) check, sk_is_mptcp(sk) reads is_mptcp from the
wrong struct.  If non-zero, mptcp_subflow_pm_listener() dereferences NULL
icsk_ulp_data and crashes the kernel; if zero, the mptcp_sock is attached
as req->rsk_listener.

Adding !sk_is_tcp(sk) to the initial check would prevent both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217052255.1829=
31-1-jiayuan.chen@linux.dev?part=3D1
