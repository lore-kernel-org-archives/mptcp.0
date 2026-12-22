Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933357;
	b=2kfp/wV2ALuIliApU2E/ULAfruLr1xBP14wBBiLtbQEi9cBlmSWsQugULRmpSu3A580Q
	 Uit5yL68XX66BJM0qgqq1vBIs/zNKH77ilVWEtWVSjvcUcluRWuH6edTgZ2MJiv2m+NtG
	 KBcHdDyBwdq8r1SNWtsd+/lK5+Pwqxnb+i2cCZkWUEGzdIkR8K4iHHrQNqLVJgeVis84m
	 HWfkZv8cOCNsELgwa8H0z1f51hxIft4kuPA9nsi1XYGY8nli5jmvCSbHfIrwAEqHn9u5Q
	 r/6CJHpzezRfrehJ5YYhbJMhj6xUPtIToSrcvfuz+FRo6VLTukwKmyY8WGNlSHlsKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PXwtzTuDEoonTtqTM9r7Az7Wh4FJT2d1CBjGH1R/3jU=;
	b=AN3g7GQSHSWL/vGcHa36eRTVCKaurDristBk37o62pmMZr23fWZBJw1kUMB5twrlyttm
	 klckrD0Ajg65EVfaeWjAp1jP2/MGOp3GMu004peyU4VEgfS2aLq1g+Bm20YEQB9byqj7y
	 79y9FqzrS/df4OJkKVQHcApBR/dxfFP4Ms2qqBppDK0focZJBcy8AvxZCTnydyePScQ4c
	 fJvDlKXOLOuMJgR7KuZJaBSLa/K1IkhBDzMk2s+GXjbziTpF6gk/AlnGHnDcKogLEbOx3
	 BwCH4oOIvcZRDAZFPbB04pTYPfBFnL3aM7d0pNIxvqIuhj3HY8hJO+x5IqatvjnkKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NW8KMg34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E124D606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NW8KMg34
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F6F1F000D9;
	Tue, 22 Dec 2026 09:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933356;
	bh=PXwtzTuDEoonTtqTM9r7Az7Wh4FJT2d1CBjGH1R/3jU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NW8KMg34hUolHZ9azCqyD9FNQgnLKk5BaNTkXNvxrP2NdO1HOMTTf3eVEiJyO/YUC
	 Ex6+YtyoKdorv9ZdkQHvqCvFEwczGZsPysdagfMJOpGzH7IccQak6eJAN8XRR9Gc3H
	 6LA8YNEulVNJMqZAFt01HwAdKUG1MWffMQJWa5trllVAsUEDDVwnwwx531hSVFwHid
	 m9eC94iAXZ+C967i8UpOoTFqn5va1lFlfNG8cVFJ/sxzyiBMMAqAj4EI30xeuQgygA
	 c3qftiwTMuIb6/5U9ieoHnrC4zOHCditzLTtKFakvHZTdVi4EWWx+FkadSc0GV7Q+s
	 tVESP75KonWrg==
Message-ID: <sashiko-outbox-284103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v19 3/7] mptcp: add msg_zerocopy support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <87756ee67c5c48ee2d4606900fb362f663959b65.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
 <87756ee67c5c48ee2d4606900fb362f663959b65.1797932095.git.geliang@kernel.org>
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
Date: Tue, 22 Dec 2026 09:55:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: unconditional subflow locking in mptcp_zcopy_tail()
- [Medium] mptcp: unaligned burst size double-charges pages in
  mptcp_zcopy_sendmsg()
--

commit f63bff6f5851c36ea61ed693b50ad7980fd6a867
Author: Geliang Tang <geliang@kernel.org>

mptcp: add msg_zerocopy support

This commit adds MSG_ZEROCOPY send support for MPTCP sockets by pinning user
pages into a variable-length skb_frag_t vector embedded in mptcp_data_frag
and adding ubuf charge and abort helpers in skbuff.c.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 99ac6a61284e6..2558493c98738 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
[ ... ]
> @@ -2113,28 +2266,223 @@ static void mptcp_rps_record_subflows(const stru=
ct mptcp_sock *msk)
[ ... ]
> +static struct ubuf_info *mptcp_zcopy_tail(struct mptcp_sock *msk)
> +{
> +	struct mptcp_subflow_context *subflow;
> +	struct mptcp_data_frag *tail;
> +
> +	tail =3D list_last_entry_or_null(&msk->rtx_queue,
> +				       struct mptcp_data_frag, list);
> +	if (!tail || !tail->ubuf)
> +		return NULL;
> +	if (msk->first_pending)
> +		return tail->ubuf;
> +
> +	/* TCP may still have the last mapping corked. The dfrag holds the
> +	 * ubuf reference after we drop the subflow lock.
> +	 */
> +	mptcp_for_each_subflow(msk, subflow) {
> +		struct sock *ssk =3D mptcp_subflow_tcp_sock(subflow);
> +		struct sk_buff *skb;
> +		bool slow, reuse;
> +
> +		if (skb_queue_empty_lockless(&ssk->sk_write_queue))
> +			continue;
> +
> +		slow =3D lock_sock_fast(ssk);
> +		skb =3D tcp_write_queue_tail(ssk);
> +		reuse =3D skb && skb_zcopy(skb) =3D=3D tail->ubuf &&
> +			mptcp_skb_can_collapse_to(msk->write_seq, skb,
> +						  mptcp_get_ext(skb));
> +		unlock_sock_fast(ssk, slow);
> +		if (reuse)
> +			return tail->ubuf;
> +	}
> +	return NULL;
> +}

[Severity: Medium]
Can mptcp_zcopy_tail() avoid locking every subflow when tail->ubuf cannot
be reused?

In steady-state streaming, __mptcp_push_pending() drains msk->first_pending
to NULL while in-flight dfrags remain on msk->rtx_queue.  The next
MSG_ZEROCOPY sendmsg() then walks all subflows and takes lock_sock_fast(ssk)
on each one with queued skbs, contending with softirq processing.

Because this runs before msg_zerocopy_realloc() checks its 512 KiB
byte_limit, bulk sends pay O(subflows) lock acquisitions only to allocate
a new ubuf anyway.  Checking reuse eligibility under lock_sock(sk) first,
or tracking the last subflow pushed to, would avoid the wasted locking.

> +static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
> +				   struct ubuf_info **ubuf, u32 copy_limit)
> +{
[ ... ]
> +	copy_limit =3D min3(copy_limit, (u32)MPTCP_SEND_BURST_SIZE, (u32)space);
> +	copy_limit =3D min_t(size_t, copy_limit, iov_iter_count(iter));
> +	nr_pages =3D iov_iter_npages_cap(iter, MAX_SKB_FRAGS, copy_limit);
> +	overhead =3D struct_size(zf, frags, nr_pages);
> +	/* Even a small SO_SNDBUF must allow one page to make progress. */
> +	space =3D max(space - overhead, (int)PAGE_SIZE);
> +	nr_pages =3D min(nr_pages, space >> PAGE_SHIFT);
[ ... ]
> +	sk_wmem_queued_add(sk, used * PAGE_SIZE + overhead);

[Severity: Medium]
Does capping copy_limit to MPTCP_SEND_BURST_SIZE double-charge boundary
pages in sk_wmem_queued?

MPTCP_SEND_BURST_SIZE is 65428 bytes, which is not page-aligned and is 108
bytes smaller than a 64 KiB page.  Because each burst allocates a new dfrag
and charges used * PAGE_SIZE + overhead independently, every burst after the
first in a contiguous bulk send starts mid-page and straddles a boundary.

On 64 KiB page architectures, those bursts span two pages and charge 128 KiB
plus overhead for 65428 bytes of payload, cutting effective sk_sndbuf
capacity in half.  When remaining space clamps nr_pages to 1, a burst pins
only the 108-byte page tail while charging a full 64 KiB plus overhead.

On 4 KiB page systems, each subsequent burst spans 17 pages instead of 16,
double-pinning the boundary page and inflating sk_wmem_queued by 4 KiB per
burst.  Aligning the burst cap to PAGE_SIZE or avoiding double-charging
shared boundary pages like zerocopy_fill_skb_from_iter() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797932095.gi=
t.geliang@kernel.org?part=3D3
