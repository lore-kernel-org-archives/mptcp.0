Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820780;
	b=ZJaqUS6KRyy/E76bfAoX/hJbfSjj33B4l59eWlp2UF8UaSUP6B8+07txCFeLmMmGGodm
	 pAMqqaYohlRi8SOnHJpJYGBTMpRx/AihbX9txoWFmhwg9kUEEsik50ksHuiQywIhmRs5A
	 ROiXil75b7EDTEH+kcai/p/x1Zud4JXz91xB/7bH1O20bZqSiKvSqWoWa+RjV9nVzlOOy
	 pXMstEPETlZpVTzOiiBIpLL6g2Zo+R2Ix2hiiSZY4jyRVz5NlVVCoyszrdvt86ALsz6Z8
	 rcAATX4Uu5dWn6wJnKISLhlsf+M+h8avjZ9KssWUjDk+URSTRrrlJ2F5eGZZ8Lrbc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZYbYgJB5qB43BgaSq31qy+Sac/SXtLSJ4uVn78TGjYU=;
	b=z9CDwESSfTS6TeNS6mK/h9KusSIWVWla9Ew41IH1rXmTTR7qTCSftHy81LMm1gtjGjHZ
	 Y3ZOmQXGx3cfY/m0Qenba96lXSOwOzXlUZf6T1RvpESKaP8ew4w04Ijp+4kBKK5VSLnbD
	 EmYUvtQ21IHxVPP2ZK3z5mPSk/tj1O7Ru01oLZD6HoLLiK3VgZsmSVZBeD3ZlNSKC/tWq
	 0emytQTnb6onzU6tNSwEIpZxfdJC9y7Dd3MPJmXFPuBqlDJk9VlraqpTSsm5kZh7ChRE8
	 MinrAB036U213UV0On0A+yHrGOIERsPUK7r7I2GghwALXv4WevoydwqeCremI/48I3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1pBj6RD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDB0606A339
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1pBj6RD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A881F000DB;
	Mon, 21 Dec 2026 02:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797820780;
	bh=ZYbYgJB5qB43BgaSq31qy+Sac/SXtLSJ4uVn78TGjYU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R1pBj6RD3NdTEb+JMz06rk6F8dOZsFvdhSrMZdzXlIOLEvSo36GmtaDcSVehgA1xk
	 7zifGavLlcmY0GEfAnpz1qBOxNF67XwuMehJ6gK587JclNko5bwTsnTDr6Frgw/hhD
	 vtTjA4nJ0r051iJYx6I2MaAa2IE+ssDt8U/mi78sbkNDDuhpWFkTH15Vt774a4cfYC
	 oCu+AcFS9EGvld80VPeoRP+OY+47QpX0a8x6TiIWkiyIPYa5/F1DJsAg6BxQhorika
	 7C6mdvpimVXdIIONGb6trph89K872q3sL0jVD8ffPAj72nnLZNleOmOffnuvT1XSr0
	 RmCCyKawXwIow==
Message-ID: <sashiko-outbox-280863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v18 3/7] mptcp: add msg_zerocopy support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <7b1b56db792a4a7bb333b4b582de03d5f2b23529.1797818330.git.tanggeliang@kylinos.cn>
References: <cover.1797818330.git.tanggeliang@kylinos.cn>
 <7b1b56db792a4a7bb333b4b582de03d5f2b23529.1797818330.git.tanggeliang@kylinos.cn>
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
Date: Mon, 21 Dec 2026 02:39:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_pending_tail() defeats ubuf reuse and TSO/GSO
  coalescing
- [Low] mptcp: direct access to private ubuf_info_msgzc accounting
  fields
--

commit d6a55ecd417d94d8dce64142f40a463dd167744c
Author: Geliang Tang <geliang@kernel.org>

mptcp: add msg_zerocopy support

This commit adds MSG_ZEROCOPY send support for MPTCP sockets by pinning user
pages into a variable-length mptcp_zcopy_frag on the retransmission queue a=
nd
attaching the shared ubuf_info to subflow skbs.  It also updates the
MSG_ZEROCOPY documentation to include MPTCP.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 99ac6a61284e6..64bd11fd46715 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -2113,28 +2261,241 @@ static void mptcp_rps_record_subflows(const stru=
ct mptcp_sock *msk)

[ ... ]

> +/* msg_zerocopy_realloc() accounts for two pages beyond the byte count.
> + * Short, discontiguous iovecs can cover more pages than that.
> + */
> +static size_t mptcp_zcopy_charge(const struct iov_iter *iter)
> +{
> +	size_t len =3D iov_iter_count(iter);
> +	int pages;
> +
> +	if (!iter_is_iovec(iter))
> +		return len;
> +
> +	pages =3D iov_iter_npages(iter, INT_MAX);
> +	if (pages > 2)
> +		len =3D max(len, (size_t)(pages - 2) << PAGE_SHIFT);
> +	return len;
> +}
> +
> +/* An aborted append leaves its byte and page charges on the shared ubuf=
. */
> +static void mptcp_zcopy_abort(struct ubuf_info *ubuf, size_t charge,
> +			      unsigned int old_pages)
> +{
> +	struct ubuf_info_msgzc *uarg =3D uarg_to_msgzc(ubuf);
> +
> +	if (uarg->len > 1) {
> +		struct mmpin *mmp =3D &uarg->mmp;
> +
> +		uarg->bytelen -=3D charge;
> +		if (mmp->user && mmp->num_pg > old_pages) {
> +			struct mmpin extra =3D *mmp;
> +
> +			extra.num_pg -=3D old_pages;
> +			if (old_pages)
> +				get_uid(extra.user);
> +			else
> +				mmp->user =3D NULL;
> +			mmp->num_pg =3D old_pages;
> +			mm_unaccount_pinned_pages(&extra);
> +		}
> +	}
> +	net_zcopy_put_abort(ubuf, true);
> +}

[Severity: Low]
Should these ubuf_info_msgzc accounting operations live in net/core/skbuff.c
helpers instead of reaching into private uarg fields from MPTCP?

Other msg_zerocopy callers treat len, bytelen, and mmp as skbuff.c internal=
s.
Here mptcp_zcopy_charge() hardcodes the +2 slack page formula,
mptcp_zcopy_abort() mutates bytelen and mmp directly, and
mptcp_zcopy_sendmsg() reads them to check for wraparound and UID mismatches.

Any future change to skbuff.c zerocopy accounting could silently corrupt
locked_vm accounting or user_struct refcounts in MPTCP.

> +static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
> +				   struct ubuf_info **ubuf, u32 copy_limit)
> +{

[ ... ]

> +	/* Reserve the ID after allocating the dfrag, before pinning pages. */
> +	if (!*ubuf) {
> +		struct mptcp_data_frag *tail =3D mptcp_pending_tail(sk);
> +		struct ubuf_info *prev =3D tail ? tail->ubuf : NULL;

[Severity: Medium]
Does using mptcp_pending_tail(sk) here prevent ubuf reuse and TSO/GSO
coalescing across consecutive MSG_ZEROCOPY sendmsg() calls?

At the end of mptcp_sendmsg(), __mptcp_push_pending() drains
msk->first_pending to NULL whenever an active subflow has send-buffer space
and peer window, even if tcp_push() leaves the tail skb unsent on
ssk->sk_write_queue (for example under tcp_autocorking or TCP_CORK).

On the next sendmsg(), mptcp_pending_tail(sk) returns NULL because
msk->first_pending is NULL, so msg_zerocopy_realloc() allocates a fresh
ubuf_info and notification instead of sharing the existing one.

When mptcp_sendmsg_frag() then pushes the new dfrag, skb_zcopy(skb) !=3D
dfrag->ubuf marks PSH on the unsent tail skb and allocates a new skb,
defeating TSO/GSO coalescing and autocorking on sub-size_goal writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797818330.gi=
t.tanggeliang@kylinos.cn?part=3D3
