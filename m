Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908769;
	b=jKWQ+dEnYIaK3nooXee/XEdWrLPxEgiXGFDl9VhyNDXFUJVkj4cJr23m0nNM7pimwQl/
	 PQWeDjWEzq1Bcq7cetkU+HLw8zSXMOIHOH8Cqt+oMsf2/n5Zut/YCRqHPvV4tBbut5TJa
	 1Laqinetj+nnED0XLB+HgxaPP9S0aiBRvkOwpom5hhwqVfHn1KIbTS56CRLd6RGb36De0
	 O8CqHAfRQ29ScWTPGu9tqOj3VSe00HYQv5G/fwZ364zS1qbtyLPx7mJOMonf8mgdSu9MZ
	 JQOwvZ2VUXQpnHhn8SYanJo2BlRfSoWWKyqSzCMw3YEh6+eDVj2BFIXFohTQbStoijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908769;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dZW9G8rF9G9nVfNJM8yKpLe8s8rOCEuxpgHXASfDkJ0=;
	b=L9xcpx8/YxrrbqXmLIPuiNy12DU4NB7m5S1jRHgx4loHBfUzNQWZlOyuEceNJSNatHRS
	 +bM6TwuHHo3ra1Qoo7OHuajNOtIKVpoA+8lj3aS7v8VPRkFuJcOh5KYl2xxoUltj/rizh
	 xnUR99jY1/XQ4MHn6e4W+Fav5m6zg2WfLFNt/yftwlfcuqDOtz94bx5b6J637llgBHNZ2
	 1wGai6EZFwv0RwSOvP873efK42qXgzkvxu43euCKU/yeVQlwkvwhQnS7f9bjP7TKlcWOj
	 GYGgcMFOa/OIkcU/3oSeeE8AXy8vMfTplhUHg7Zq/t6mJ4N4FBi5+oMURq9/QYyk9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l1ewaLu/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BA0606A334;
	Thu, 10 Dec 2026 13:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1ewaLu/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBFA11F00A1D;
	Thu, 10 Dec 2026 13:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908769;
	bh=dZW9G8rF9G9nVfNJM8yKpLe8s8rOCEuxpgHXASfDkJ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l1ewaLu/bLEiI0S8p5VxGTazeEYGl8LkIQTKfhx3eH1s6wS4DDolf5/ouN8zG+DgU
	 4zF2fQ0fCeiaO5hdsrcSZyC1FBJGeL01q9B1AnBDvMh7fYyZn8LDKyPX3J98uGuTcn
	 WaN2KoF6DZrORlT6IvkVVtTJe7Wu04BJDN4sKN1hI+QYZVEU3WTfnuDGV9VY+pbY7R
	 k3pv55ZLd6aft/2pWFuaR80ucj6RBYKe8V1dth93uLkWYjFI0B6TvW+zqeQEl6Jnau
	 PElSzFZXmv5wHKwD5qdizPndl7tzQ2hwy9dzvgrY0jm4t7QIo6E4BTwtqGICLNPQkl
	 o2ZTSvOfNM0rg==
Subject:
 Re: [PATCH net 7/9] mptcp: do not fallback while old data is in flight
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:28 +0000
Message-ID: <179690876835.3148.7397437016062156394@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-7-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-7-60e7d20d3bb6@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp: fallback after old_data_pending clears stalls receiver
  permanently
- [Medium] This patch blocks this side's own fallback while
  `old_data_pending` is set, but only inside `mptcp_try_fallback()`…

--

mptcp: do not fallback while old data is in flight

This patch refuses an MPTCP fallback while old data is still queued or in
flight on the subflow. Old data here means a zero window probe, or data
reinjected after a failed MP_JOIN, mapped to DSNs below snd_nxt. It tracks
this with a new old_data_pending bit and old_data_end sequence, and delays
the infinite mapping that answers an MP_FAIL until the bit is cleared by a
DSS that is not an infinite map.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 617358ff7f990..0c3a6aff74791 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1324,6 +1324,12 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
>  			return true;
>  	}
>  
> +	/* DSS acking the old data, not an infinite map: no peer fallback */
> +	if (unlikely(subflow->old_data_pending) &&
> +	    !(mp_opt.use_map && !mp_opt.data_len) &&
> +	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
> +		subflow->old_data_pending = 0;
> +
>  	/* we can't wait for recvmsg() to update the ack_seq, otherwise
>  	 * monodirectional flows will stuck
>  	 */

[Severity: High]
Once old_data_pending is cleared here, mptcp_try_fallback() and the
delayed infinite map in mptcp_sendmsg_frag() allow a fallback again.
Is a fallback really safe at that point?

The probe or the reinjected bytes have consumed subflow sequence
space. For K bytes mapped below msk->snd_nxt, mptcp_sendmsg_frag()
advances tcp_sk(ssk)->write_seq and subflow->rel_write_seq by K, but
msk->snd_nxt does not move. From then on, every new byte at DSN D is
sent at a TCP sequence K bytes further than on a subflow that never
carried old data.

On the receiver, these K bytes come with a valid mapping and are
dropped as duplicates by mptcp_subflow_discard_data(), which only
advances copied_seq. Nothing keeps track of the offset between the
subflow sequence space and the DSN space.

Then, once the bit is clear:

sender: mptcp_sendmsg_frag()
  send_infinite_map && !old_data_pending
    mptcp_update_infinite_map(), falls back

receiver: subflow_check_data_avail()
  get_mapping_status()
    MAPPING_INVALID for the infinite map (data_len == 0), or
    MAPPING_NODSS if a middlebox stripped the options
  mptcp_try_fallback() succeeds
  subflow->map_seq = __mptcp_expand_seq(subflow->map_seq,
                     subflow->iasn + TCP_SKB_CB(skb)->seq -
                     subflow->ssn_offset - 1)
  __mptcp_move_skb()
    after64(map_seq, msk->ack_seq): mptcp_data_queue_ofo()

Here map_seq is D + K while msk->ack_seq is still D, so the skb goes
to msk->out_of_order_queue. All the following skbs are shifted the
same way, and the gap [D, D + K) is never filled. The DATA_FIN seq
that subflow_sched_work_if_closed() derives from map_seq is shifted
too, so the reader would hang forever, with no data and no EOF.

The MP_FAIL case looks like the most direct trigger, as this patch
explicitly waits for the bit to clear before sending the infinite
map, but a middlebox stripping the DSS once the bit is clear ends the
same way. The commit message presents the fallback as safe once the
old data is acked with a DSS, which does not seem to be the case.

For comparison, __mptcp_retrans() clears msk->allow_infinite_fallback
for good once data has been sent again on a subflow. Should mapping
old data again in mptcp_sendmsg_frag() do the same, so that a later
fallback attempt resets the subflow instead? Or is the receiver
expected to account for the discarded bytes when it computes map_seq
after a fallback, e.g. using the DSN carried by the infinite map? In
the middlebox case there is no DSN to use, so I am not sure the
receiver side alone can handle it.

The later patches in the series don't seem to change this either.

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 73bd9a3008f64..eea000827d52d 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

[ ... ]

> @@ -1345,6 +1347,11 @@ static inline bool mptcp_try_fallback(struct sock *ssk, int fb_mib)
>  	struct mptcp_sock *msk;
>  
>  	msk = mptcp_sk(sk);
> +
> +	/* queued old data would be sent without mapping after a fallback */
> +	if (subflow->old_data_pending && !__mptcp_check_fallback(msk))
> +		return false;
> +

[Severity: Medium]
This check only exists in mptcp_try_fallback(). Should mptcp_subflow_fail()
in net/mptcp/subflow.c also refuse while old_data_pending is set?

Before committing to MP_FAIL recovery, it still only checks
allow_infinite_fallback:

net/mptcp/subflow.c:mptcp_subflow_fail() {
	spin_lock_bh(&msk->fallback_lock);
	if (!msk->allow_infinite_fallback) {
		spin_unlock_bh(&msk->fallback_lock);
		return false;
	}
	msk->allow_subflows = false;
	...
}

Take the first subflow with checksums enabled and valid_csum_seen set. A
zero window probe is queued, or data was reinjected after a failed MP_JOIN.
So old_data_pending is set, and allow_infinite_fallback is still true. Then
a segment with a bad checksum arrives:

subflow_check_data_avail()
  status == MAPPING_BAD_CSUM
  mptcp_subflow_fail()
    allow_subflows = false, arms fail_tout, sends MP_FAIL

peer: mptcp_pm_mp_fail_received()
  send_infinite_map = 1
  falls back when it queues the infinite map

Once the peer has fallen back, the only DSS it sends is the infinite map.
The new check in mptcp_incoming_options() above skips infinite maps on
purpose. So if the peer's last plain DSS ack did not cover old_data_end,
the bit can never clear.

When the peer's infinite map arrives, get_mapping_status() returns
MAPPING_INVALID because data_len is 0. subflow_check_data_avail() then
takes this path:

	if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
		...
		subflow->reset_transient = 0;
		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSRESET);
		subflow->reset_reason = status == MAPPING_NODSS ?
					MPTCP_RST_EMIDDLEBOX :
					MPTCP_RST_EMPTCP;

This side has already started MP_FAIL recovery. Is it intended that the
only subflow is then reset as a DSS protocol error (DSSRESET, EMPTCP)? If
plain segments without a DSS arrive first, the reset goes through
MAPPING_NODSS with EMIDDLEBOX instead.

There may also be a data problem. This side asked the peer to fall back
while its own old data was still queued or in flight. Reinjected data could
still be held back by cwnd behind the MP_FAIL ACK. Can some of those bytes
reach the peer after its fallback, and be delivered to the application a
second time before this side's reset arrives?

The commit message says:

    This only prevents a fallback of this side: if a middlebox removes the
    DSS of these old bytes, the peer can still fall back on its own

In this case, though, the peer falls back because this side asked it to.

Would it avoid both problems to refuse in mptcp_subflow_fail() while
old_data_pending is set? The caller would then reset early with
EMIDDLEBOX, and the peer would never fall back.

The later patches in the series don't seem to change mptcp_subflow_fail(),
mptcp_pm_mp_fail_received() or the infinite map exclusion. If so, this
still applies at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
