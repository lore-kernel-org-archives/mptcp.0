Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764722;
	b=g6LdKCQi5+cWpb+nUpcTzcJCPQpK79nfgrH/AX+ReejB0E3extWF0A4EpJM7IDpPhM5F
	 QAKpcVqhnPXdoDlSM9XciaQD3uT81E+vNLMN6t+yIm3NJUwMuQZ8iD8NwiJvz3O49YVH7
	 uu6exyBw48JfrvXRRddK0G+fprz+VwP11Ci22rt3nuwRZzg7cYxNlC+r0kihhy3ielehe
	 0/CpEDyGV1AdlKb5QAkrOb32xTjuua2RDIzxekrKmEGfoUHVdhmIkKI+ebVsRShPmbvRI
	 2zwLjGz9s/zBE66MxTtm1Sqa0rnyE5mtv6VICbcT+pV4K6eRRfzRWBjreqSJmDdmnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764722;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FHuEC82DIzrohJvVTY3eP6/G4pdykmUhNeGZmafWB8E=;
	b=I/M0UTKua7BHkwsu/cMh909otPpnYpBPwhEy35lUGbxPpd5AaJs9GSmwI5SpckgNPO1M
	 NZE2bVZGWFyOmsqDO/gOzQVZ5ztgfbpoepr4LeFNltngYzzQKeLzUn8czOnoQmt0h7SFN
	 nSUD9ftYlR+Rz99uyHZaVYsJevWSlWmJ9i2GF1ckMsNLZtSvuY5ISs6UrQqXBb3UqbVhw
	 CGrwx/5Kd969fn2MkTUut0Qr0bn5jQlVeozyiDjjWFTSpYTmOSWeYrRcwaio1VOr6HcWm
	 JsnYP5iScHTaEy3CYZWT+ya5a2+/vquhZ6snPYVzHIfe8mHdosOy3c5r7XFsUmFVmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKWMVejR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806C6606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 00:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKWMVejR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019C81F000C4;
	Fri,  1 Jan 2027 00:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764722;
	bh=FHuEC82DIzrohJvVTY3eP6/G4pdykmUhNeGZmafWB8E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DKWMVejR16SqUN1Pq4rjbSMUyOZIfshUyF6GDG9d/BR3XRHQ4G55Cd/qwGmSgLIpF
	 D+Uuf4n81bZXRxY9Bmz1MEFAfdj37Lk6mHQG9EgUSQS88N94SOeEdCemCgn7g8+XQg
	 Dn/kSocOPGsLVl3eXyW1odtdYh0/LSwZ6AmrDAlFsJ1J9eKR8fB5ojYXAqhIzpR98A
	 NnXgGjKG76vnXlrSnJia1BT1k2rztClOLVNgFod5Z1h/SxaTkEWo3s9jnWATF4wLre
	 4XgRWXYwEo9BzZ3j/9KUYw9PyC5l6Vsno8nkGgzRYFaEUnTAQpHSmqldIGX2+6pH2N
	 lw1XKEM5VpZ4A==
Subject: Re: [PATCH mptcp-next mptcp-net v2 8/8] mptcp: merge small writes
 with data already sent
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 01 Jan 2027 00:52:01 +0000
Message-ID: <179876472160.3131.15281876538211087144@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-8-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-8-13c35b87e269@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message states without qualification that "The
  retransmissions then contain many consecutive messages, as with bulk…
- [Low] The __mptcp_clean_una() hunk (net/mptcp/protocol.c) fixes a bug
  that was already reachable before this patch, but it is bundled in an…
- [Low] The commit message says that the patch "needs the previous
  commits improving the retransmissions with checksums", but does not…
- [Low] In mptcp_sendmsg() (net/mptcp/protocol.c), a blocking Fast Open
  send with MSG_EOR can mark a fragment from another writer as the end…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but struct
  mptcp_data_frag (net/mptcp/protocol.h) stores data_len, offset and…
- [Low] This problem wasn't introduced by this patch, but the comment
  above mptcp_frag_can_collapse_to() (net/mptcp/protocol.c) lists only…

--

mptcp: merge small writes with data already sent

This patch lets mptcp_sendmsg() append new data to the last fragment of the
rtx queue even if this fragment has already been sent, so that MPTCP-level
retransmissions cover more small messages at once. It also makes
__mptcp_clean_una() free the acked part of the first fragment when all the
sent data has been acked.

> When the receiver drops data over its memory limits, the sender only
> resends one data fragment per idle subflow each time the MPTCP-level
> retransmission timer fires, so usually every 200 ms at best. With small
> messages, that can be so slow that the connection looks stuck: each
> fragment then contains only one message, because new data is only added
> to the last fragment if it still has some data to send.
>
> This has been observed with a receiver setting a small SO_RCVBUF, and
> two paths with different latencies: only one message of up to 82 bytes
> was resent per timeout and subflow, and transfers of less than 3 MB were
> not over after 160 seconds.

[ ... ]

> socket. The retransmissions then contain many consecutive messages, as
> with bulk data.

[Severity: Low]
This isn't a bug, but is this statement accurate for all senders?

In mptcp_sendmsg() (net/mptcp/protocol.c), the tail fragment is only reused
if mptcp_frag_can_collapse_to() accepts it:

	return df && !df->eor &&
		pfrag->page == df->page &&
		pfrag->size - pfrag->offset > 0 &&
		pfrag->offset == (df->offset + df->data_len) &&
		df->data_seq + df->data_len == msk->write_seq;

The page_frag usually comes from sk_page_frag(), which returns
&current->task_frag. If the same thread writes to another socket between two
small writes, pfrag->offset or pfrag->page changes, and a new dfrag is
carved.

With MSG_EOR, dfrag->eor is set on the tail, so the next message also gets
its own dfrag.

In both cases, one small message is still resent per timeout and subflow, as
described in the first paragraph.

The multi-socket limitation is only in the notes below the --- line, so it
will not be in the git history, and MSG_EOR is not mentioned. Could both be
added to the commit message, along with the result of the 160 seconds test
once the patch is applied?

[ ... ]

> This is an optimisation, not a fix for the stable versions: it needs the
> previous commits improving the retransmissions with checksums.

[Severity: Low]
This isn't a bug either, but could the required commits be named here, with
the consequence of missing them?

The notes below the --- line say that the patch has to be applied after
"mptcp: csum: update the send head after a rtx", because it makes the
warning fixed there easier to trigger. That information will not be in the
git history.

On a tree with this patch, but without that commit, and with checksums
enabled:

mptcp_sendmsg()
  appends data to a dfrag already sent, first_pending points to it again

__mptcp_retrans()
  __mptcp_push_retrans()
    resends the whole dfrag, including the part not sent yet
  first_pending is not updated

__mptcp_clean_una()
  everything is acked, dfrag == msk->first_pending
  WARN_ON_ONCE(!msk->recovery), and the acked data is not freed

Someone backporting this patch alone, because of the stall it describes,
could then hit this WARN_ON_ONCE() more easily.

Is this dependency also the right reason for not targeting stable? The three
previous "mptcp: csum: ..." commits all have a Fixes: tag.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b42d4721511f0..de15844e5ac60 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1295,7 +1295,9 @@ static void __mptcp_clean_una(struct sock *sk)
>  		dfrag_clear(sk, dfrag);
>  	}
>  
> -	dfrag = mptcp_rtx_head(sk);
> +	/* might have a part not sent yet, even if snd_una == snd_nxt */
> +	dfrag = list_first_entry_or_null(&msk->rtx_queue,
> +					 struct mptcp_data_frag, list);

[Severity: Low]
Should this hunk in __mptcp_clean_una() (net/mptcp/protocol.c) be a separate
patch, placed before this one, with its own Fixes: tag?

It looks like the issue was already reachable without the new merging:

- A bulk fragment is cut at the MPTCP-level window edge, so its
  already_sent is lower than its data_len.

- The peer acks everything sent with a closed window, so snd_una == snd_nxt.

- mptcp_rtx_head() returns NULL, and the acked part is not trimmed nor
  uncharged:

	if (msk->snd_una == msk->snd_nxt)
		return NULL;

- mptcp_send_limit() can then return 0 because of data already acked, until
  the window reopens and the rest of the fragment is sent and acked:

	if (sk->sk_wmem_queued >= READ_ONCE(sk->sk_sndbuf))
		return 0;

On fallback sockets, mptcp_incoming_options() always sets snd_una to snd_nxt
before the cleanup, so the trimming was always skipped there.

The commit message says that the patch is not for stable because it needs the
commits about retransmissions with checksums, but this hunk doesn't use
anything from them. If the impact is considered too small for stable, could
the message say that instead?

[ ... ]

> @@ -2230,10 +2232,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  		if (!copy_limit)
>  			goto wait_for_memory;
>  
> -		/* reuse tail pfrag, if possible, or carve a new one from the
> -		 * page allocator
> +		/* reuse tail pfrag, if possible, even if already sent, or carve
> +		 * a new one from the page allocator
>  		 */
> -		dfrag = mptcp_pending_tail(sk);
> +		dfrag = mptcp_rtx_tail(sk);
>  		dfrag_collapsed = mptcp_frag_can_collapse_to(msk, pfrag, dfrag);

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but could the
comment above mptcp_frag_can_collapse_to() (net/mptcp/protocol.c) also
mention the EOR restriction?

It only lists three conditions:

/* we can append data to the given data frag if:
 * - there is space available in the backing page_frag
 * - the data frag tail matches the current page_frag free offset
 * - the data frag end sequence number matches the current write seq
 */

The function also checks !df->eor, which fails when the previous message was
sent with MSG_EOR. The code is correct, only the comment is incomplete.

>  		if (!dfrag_collapsed) {
>  			if (!mptcp_page_frag_refill(sk, pfrag))
> @@ -2276,9 +2278,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  		if (!dfrag_collapsed) {
>  			get_page(dfrag->page);
>  			list_add_tail(&dfrag->list, &msk->rtx_queue);
> -			if (!msk->first_pending)
> -				msk->first_pending = dfrag;
>  		}
> +		if (!msk->first_pending)
> +			msk->first_pending = dfrag;
>  		pr_debug("msk=%p dfrag at seq=%llu len=%u sent=%u new=%d\n", msk,
>  			 dfrag->data_seq, dfrag->data_len, dfrag->already_sent,
>  			 !dfrag_collapsed);

[Severity: Critical]
This is a pre-existing issue, neither introduced nor made worse by this
patch, but can dfrag->offset and dfrag->data_len be truncated on kernels
built with 256 KiB pages (selectable on hexagon and powerpc 44x)?

struct mptcp_data_frag (net/mptcp/protocol.h) uses u16 fields:

	u16 data_len;
	u16 offset;
	...
	u16 already_sent;

With such pages, skb_page_frag_refill() sets pfrag->size to 262144.
mptcp_carve_data_frag() then stores an int in a u16, without a bounds check:

	dfrag->offset = offset + sizeof(struct mptcp_data_frag);

For a fragment carved at offset 65536, with a 32-byte header, dfrag->offset
is 32. mptcp_sendmsg() uses it to find where to copy the user data:

	offset = dfrag->offset + dfrag->data_len;
	psize = pfrag->size - offset;
	...
	ret = do_copy_data_nocache(sk, psize, &msg->msg_iter,
				   page_address(dfrag->page) + offset);

Can this overwrite in-flight data and live mptcp_data_frag headers at the
start of the page_frag, including the list pointers later used by list_del()
in dfrag_clear()? Many small MSG_EOR writes with a large enough SO_SNDBUF
look sufficient to get there.

Separately, a single copy of 100000 bytes makes this store 34464:

	dfrag->data_len += psize;

while msk->write_seq advances by the full size, so the missing bytes are
never sent.

Kernels with pages of 64 KiB or less are not affected. Would it make sense,
in a separate patch, to limit the offset and psize to what the u16 fields can
describe, or to use wider fields?

> @@ -2296,7 +2298,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  	if (copied) {
>  		/* mark the last dfrag with EOR if MSG_EOR was set */
>  		if (msg->msg_flags & MSG_EOR) {
> -			struct mptcp_data_frag *dfrag = mptcp_pending_tail(sk);
> +			struct mptcp_data_frag *dfrag = mptcp_rtx_tail(sk);
>  
>  			if (dfrag)
>  				dfrag->eor = 1;

[Severity: Low]
Can mptcp_sendmsg() (net/mptcp/protocol.c) now set eor on a fragment that was
queued by another writer, and already fully sent?

With a blocking Fast Open send where the whole message fits in the SYN,
copied is set from copied_syn, but this call doesn't create any dfrag:

Thread A, sendmsg(MSG_FASTOPEN | MSG_EOR)
mptcp_sendmsg()
  mptcp_sendmsg_fastopen()
    tcp_sendmsg_fastopen()
    __inet_stream_connect()
      inet_wait_for_connect()
        release_sock(sk)

Thread B
mptcp_sendmsg()
  queues its own dfrag and sends all of it, first_pending is NULL again

Thread A, before the data from thread B is acked
        lock_sock(sk)
  copied > 0 and msg_data_left(msg) == 0, the copy loop is skipped
  mptcp_rtx_tail() returns the dfrag from thread B
  dfrag->eor = 1

Before this patch, mptcp_pending_tail() returned NULL in this case. The same
race already existed when the data from thread B was still pending, and the
patch extends it to fragments sent but not acked yet.

No data is lost or reordered, but the next write can't be merged with this
fragment, and its retransmissions can't be coalesced with the data after it.

Could the tail be marked only if this call added data to the rtx queue?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269%40kernel.org
