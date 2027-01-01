Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764721;
	b=ZCQ5juIeQWb2pZawADLJwjz5dlFdEWzS8LkRz57MJmu0fhGE00ahWgWWEd8RM6Vd7Fux
	 Uqi93yP13ZWQpyrFXRPK7MD58bcXYH06uH5mIvJBVA4Yn3cIuwlbnjfA9Wu6CIs6AmWW9
	 daFCSWEbaIIdunaG4jD3K1BJXIXtsZ9a76QqL9Xl96GWuXfEf4Ezc20avOuqVeOsd3/aK
	 eHb5UnZ0DEFH9vsra6+fO2V58uZPAFcH2/RSePDHxoaPNo7u4fnKQ7Tduk5eFldJ7bAsx
	 NVHQUcfRDXP+kKY+jcmTJ91oZ7AYY4mHnCGIiXzkBkC5Szgm0qoTb1h2J75qdH4X1qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764721;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bCJPCHSjOB9ZU5mQZmyWBmmjGKCfoxjYAkcm/dw8ue4=;
	b=EMWyh3KMpzj9eRlDJhM43hH2yu0qB4mzRqvhvzBYWuR9O91/1kPqKRlaFUEO0+/2ZFGo
	 fiKqT1nRYnmzM3jz1wgse8qoeozUkApioJf1tZ5D0BIxWdDjo3NIS6p9erETbm1T6+cM5
	 LHnpVCdfKok4uzXH9TumHHqhGBGWOsOHN9xRergY9us4q7o5p9BSdZ4w+3wDY1TZ+YSez
	 YLirkWmT9i2EVABtZsGzhNCyHuOxV9seyTSOZ3vOcKXgPtKZOiKLE3XKriwTW5fWFttVU
	 /WZb4ysDn6TkUBkyFIYLvAQCHjBJN+Vq1gq3l3Uqt+JXxSHN6E54Kap+UvtjtZJmNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCIyaQDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6801606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 00:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCIyaQDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408751F000D8;
	Fri,  1 Jan 2027 00:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764721;
	bh=bCJPCHSjOB9ZU5mQZmyWBmmjGKCfoxjYAkcm/dw8ue4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nCIyaQDs5uHHSe68clT0IOQCcK//HbJjhAT87yHkoGBFNUW7d55Gha8y9i47HAc38
	 cCF9mm+E4tmmcy8zR9aj4H8uGzQEetMUKX6Dts098aW1/kIhzP1ZnSpgXhafLn++ov
	 z/rgfGuRdxa+PiMG6wF+MzIO3+ds0OxP7n/8FmUIzAP4xH/K3qnUWmncpieHcUEBpo
	 pMnba4+aFR8dunHiCau1SzGTetaBmS6cGfW+bRsf25EyRgZPVo4VmkTkMBZDi7xugw
	 KfWEUp2+sBfd9jb3P/Yerym6FrjdN0KhcjS1X9Jxzl6fiQI3CsltzT3gY9brZ7ljKC
	 +t0uK76x5YYog==
Subject: Re: [PATCH mptcp-next mptcp-net v2 6/8] mptcp: csum: update snd_nxt
 before a rtx
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 01 Jan 2027 00:52:00 +0000
Message-ID: <179876472081.3131.7446472695634860812@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-6-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-6-13c35b87e269@kernel.org>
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

- [Low] The comment moved into the new helper mptcp_update_snd_nxt() in
  net/mptcp/protocol.c no longer matches the code.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but at this
  commit __mptcp_retrans() in net/mptcp/protocol.c does not send a…
- [Low] This problem wasn't introduced by this patch, but when a csum-
  enabled retransmission sends new data, neither __mptcp_push_retrans()…
- [Low] This problem wasn't introduced by this patch, but with checksums
  enabled, __mptcp_push_retrans() in net/mptcp/protocol.c increments…
- [Low] This problem wasn't introduced by this patch, but msk->snd_nxt is
  a u64 written with WRITE_ONCE() without the msk data lock, e.g. in…

--

mptcp: csum: update snd_nxt before a rtx

With checksums enabled, an MPTCP-level retransmission can also send new data,
but snd_nxt was only updated after the subflow had been released, so a quick
DATA_ACK for this data could be ignored. This commit updates snd_nxt just
before the data is pushed, using a new mptcp_update_snd_nxt() helper. The new
data is now counted in bytes_sent instead of bytes_retrans.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index c14a664087db8..eaa43515378e3 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1835,18 +1835,8 @@ static void mptcp_push_release(struct sock *ssk, struct mptcp_sendmsg_info *info
>  	release_sock(ssk);
>  }
>  
> -static void mptcp_update_post_push(struct mptcp_sock *msk,
> -				   struct mptcp_data_frag *dfrag,
> -				   u32 sent)
> +static void mptcp_update_snd_nxt(struct mptcp_sock *msk, u64 snd_nxt_new)
>  {
> -	u64 snd_nxt_new = dfrag->data_seq;
> -
> -	dfrag->already_sent += sent;
> -
> -	msk->snd_burst -= sent;
> -
> -	snd_nxt_new += dfrag->already_sent;
> -
>  	/* snd_nxt_new can be smaller than snd_nxt in case mptcp
>  	 * is recovering after a failover. In that event, this re-sends
>  	 * old segments.

[Severity: Low]
This isn't a runtime bug, but does the comment kept in mptcp_update_snd_nxt()
in net/mptcp/protocol.c still match the code? It continues with:

	 * Thus compute snd_nxt_new candidate based on
	 * the dfrag->data_seq that was sent and the data
	 * that has been handed to the subflow for transmission
	 * and skip update in case it was old dfrag.

The new helper has no dfrag and computes nothing, as snd_nxt_new is now an
argument. The computation is done by the callers, mptcp_update_post_push() and
__mptcp_push_retrans().

The comment also presents old segments as a failover case only, while the new
caller in __mptcp_push_retrans() normally passes a value at or below snd_nxt.

Could the comment only explain why old data is skipped, with the computation
part moved to the callers?

[ ... ]

> @@ -3195,7 +3196,9 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
>  
>  			lock_sock(ssk);
>  
> -			/* limit retransmission to the bytes already sent on some subflows */
> +			/* limit retransmission to the bytes already sent on
> +			 * some subflows, or to a whole fragment with csum
> +			 */
>  			info.sent = offset;
>  			info.limit = READ_ONCE(msk->csum_enabled) ? dfrag->data_len :
>  								    dfrag->already_sent;

[Severity: Low]
This is a pre-existing issue, but can MPTCP_MIB_RETRANSSEGS (MPTCPRetrans) be
incremented here for chunks which only carry new data?

With checksums enabled, info.limit is dfrag->data_len, so the loop in
__mptcp_push_retrans() in net/mptcp/protocol.c can continue past the data
already sent:

	while (info.sent < info.limit) {
		ret = mptcp_sendmsg_frag(sk, ssk, dfrag, &info);
		if (ret <= 0)
			break;

		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RETRANSSEGS);
		copied += ret;
		info.sent += ret;
	}

mptcp_sendmsg_frag() bounds each copy, e.g. with info->size_goal, so a
partly sent fragment can need several iterations. Once one of them has reached
the original snd_nxt, the next one only carries data that was never sent
before, but it is still counted.

net/mptcp/mib.h documents this counter as "Segments retransmitted at the
MPTCP-level". This patch excludes the new data from bytes_retrans, but not
from this counter, so the two statistics now follow different definitions.

Should the increment be skipped when the chunk starts at or beyond snd_nxt?

> @@ -3225,6 +3228,9 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
>  			}
>  			if (copied) {
>  				len = max(copied, len);
> +				/* with csum, new data can be sent and acked */
> +				mptcp_update_snd_nxt(msk, dfrag->data_seq +
> +							  info.sent);

[Severity: Low]
This isn't a bug introduced by this patch, but should msk->last_data_sent also
be refreshed when a csum-enabled retransmission sends new data?

The push path does that in __subflow_push_pending() in net/mptcp/protocol.c:

	if (err > 0)
		msk->last_data_sent = tcp_jiffies32;

Neither __mptcp_push_retrans() nor __mptcp_retrans() has an equivalent.

The new data is now counted in bytes_sent via mptcp_update_snd_nxt(). When
mptcp_diag_fill_info() in net/mptcp/sockopt.c exports both values, userspace
can then see mptcpi_bytes_sent increase while mptcpi_last_data_sent still
reports the time since an older send.

[Severity: Low]
This is a pre-existing issue, but can ack_update_msk() see a torn snd_nxt on
32-bit architectures?

msk->snd_nxt is a u64, and mptcp_update_snd_nxt() in net/mptcp/protocol.c
writes it here without the msk data lock:

	WRITE_ONCE(msk->snd_nxt, snd_nxt_new);

ack_update_msk() in net/mptcp/options.c reads it while holding only the data
lock and the lock of the subflow receiving the ACK:

	snd_nxt = READ_ONCE(msk->snd_nxt);
	...
	if (unlikely(before64(snd_nxt, old_snd_una) ||
		     after64(new_snd_una, snd_nxt)))
		new_snd_una = old_snd_una;

If the DATA_ACK arrives on another subflow, the two sides share no lock. The
comment in include/asm-generic/rwonce.h mentions that 64-bit accesses can be
split into two 32-bit ones on some 32-bit architectures.

For example, when snd_nxt goes from 0x1fffffff0 to 0x200000010, the reader
could see 0x100000010. Would a valid DATA_ACK for older data then be ignored,
delaying the release of the acked data until the next DATA_ACK?

The same unlocked write was already done in __mptcp_retrans() and
mptcp_update_post_push() before this patch.

>  				tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
>  					 info.size_goal);
>  				msk->allow_infinite_fallback = false;

[ ... ]

> @@ -3275,14 +3282,10 @@ static void __mptcp_retrans(struct sock *sk)
>  			goto clear_scheduled;
>  
>  		retrans_seq += len;
> -		msk->bytes_retrans += len;
> +		/* With csum enabled, retransmission can send new data. */
> +		msk->bytes_retrans += len - (msk->snd_nxt - snd_nxt);
>  		dfrag->already_sent = max_t(u16, dfrag->already_sent,
>  					    retrans_seq - dfrag->data_seq);
> -
> -		/* With csum enabled, retransmission can send new data. */
> -		sent_seq = dfrag->already_sent + dfrag->data_seq;
> -		if (after64(sent_seq, msk->snd_nxt))
> -			WRITE_ONCE(msk->snd_nxt, sent_seq);
>  		if (dfrag == msk->first_pending &&
>  		    dfrag->already_sent == dfrag->data_len)
>  			msk->first_pending = mptcp_send_next(sk);

[Severity: Medium]
This isn't a bug introduced by this patch, but can a pending DATA_FIN be
delayed when __mptcp_retrans() in net/mptcp/protocol.c sends the last new
data?

With checksums enabled, if shutdown(SHUT_WR) or close() is called while the
tail of the last fragment is still unsent:

__mptcp_wr_shutdown()
    increments write_seq and sets snd_data_fin_enable
    mptcp_check_send_data_fin()
        returns early, mptcp_send_head() is not NULL

mptcp_worker()
    mptcp_check_send_data_fin()
        returns early for the same reason
    __mptcp_retrans()
        __mptcp_push_retrans()
            sends the unsent tail, snd_nxt is now write_seq - 1
        msk->first_pending = mptcp_send_next(sk), which is NULL

At this point, all the conditions in mptcp_check_send_data_fin() to send the
DATA_FIN are satisfied, but the function is not called.
mptcp_check_and_set_pending() does nothing either, as there is no send head.

The push paths do handle this case: __mptcp_push_pending() calls
mptcp_check_send_data_fin(), and __mptcp_subflow_push_pending() schedules the
worker.

Does the DATA_FIN then have to wait for a later worker run, typically one
MPTCP retransmission timeout?

This is resolved later in the series by the patch "mptcp: csum: send the
DATA_FIN after a rtx", which adds the missing call right after first_pending
is advanced. Its commit message reports a reproduction with a delay of about
207 ms.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269%40kernel.org
