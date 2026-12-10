Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908768;
	b=dF/PlKmkNU/LT/Y31nSXzha+aYWnz/YfHGasbtJ0lC/nSq+/sfSaCmushlWGnb9Ldzc4
	 gWB5zmkklEq/+iF6FPOVd/qPs3l3WCxOUPt/e8dKD53SYeqjy8zNWHFs1ZjUS4FxoLCZp
	 bAeGqTQxc8akKRtdMmb4fxoPUg2PSeS4WEdbkYwTv3sgeezIPc/jw+6Q1am8v1Il696Ac
	 MdA7BFYwqIzgJgeD2NEFno86tODgp9osk1yFMTnmfWspFtVUmsHQgOV9qucK96u428QZe
	 JZpcrmOlJ0ZfHtC5yickDi3WseChEKJcCIhVzbcLQToI7gqoJUPUfQbTzKwaxx0oN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908768;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mMOX3Ociaa72zmMtoHoP/TwHWDpL1q20ebbAZAthehU=;
	b=zc3XqmyXdjuAO9FhRHjI3lrfv+cJbxbNaryqbHZVu4lgaOr2dAXTO1Srp5UNQMYBPiwT
	 c7lZQwa4H9P7VU8Qk2whgSES44mqo5Ym0sI0N8oB1IR9AaxhsnKQlQxEPRE8t/dcfGPRP
	 dGdrFn6ilZLvzX0i6PZy7tR4RNvG7doZ+6pcBhm+PcA3s2XqwtGw/m+iTgNrHScLj4mVC
	 P9H7zdAfT69urMpOx6cx/riOq2n5aVwFGdLvMvbDYLUrzmAZ0JTt0LJOycXZ13FsSamfC
	 87ktVCryAtU8rnAM7sVTWud+BqLEJY8Q8+zvasAo83nUTlGmVOmkqjTL1eHOyhTu1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xyu3AOTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5134D606A330;
	Thu, 10 Dec 2026 13:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xyu3AOTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861951F00A04;
	Thu, 10 Dec 2026 13:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908768;
	bh=mMOX3Ociaa72zmMtoHoP/TwHWDpL1q20ebbAZAthehU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xyu3AOTDTg8H5gNPgXR5zHXQz3XxA2vKB4PgUHKuosBgi2MauJvYFZq6gx147IaBg
	 qiDiqJ3On31SYl3enAg7Wpf5ah82MlmxZOAS3LJFrh5VEgOL4t5GdNAHe3VetrJoLe
	 CuBGgxie823X/suT3yH+XFip/ffRvpzPEKId/v0HfYoXyVXZlPYLMFXi3+09gL9Gji
	 SGMj2Dl4fK91sVTw5hDOnPo7ZuNJmPLKHfRQsafwVpvsn/U7v7K3UHY4xqKy69D+l8
	 HiKrtxi0ZSwp8oAR8oMlPorKQ0qXhtf5DbSkhyB5NPaOSwnI4gocStS7DUuurjw6IA
	 CMDQzbZ9F+fMQ==
Subject: Re: [PATCH net 6/9] mptcp: send the infinite map in a single segment
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:27 +0000
Message-ID: <179690876711.3148.7396720927289144879@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-6-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-6-60e7d20d3bb6@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch caps the infinite-mapping skb at `info->mss_now` in
  mptcp_sendmsg_frag() (net/mptcp/protocol.c).

--

mptcp: send the infinite map in a single segment

After an MP_FAIL with a single subflow, the skb that carries the infinite
mapping can be larger than one MSS. Once the fallback happens, its segments
carry a DSS option whose space is not reserved, so they exceed the MTU and
the transfer stalls. This patch limits the skb carrying the infinite mapping
in mptcp_sendmsg_frag() to one MSS, as computed before the fallback.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 79fcebefcea53..c93b3858216e9 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1426,6 +1426,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>  	info->mss_now = tcp_send_mss(ssk, &info->size_goal, info->flags);
>  	copy = info->size_goal;
>  
> +	/* After the fallback, the MSS no longer includes the DSS option of the
> +	 * infinite mapping: send it in a single segment.
> +	 */
> +	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map))
> +		copy = info->mss_now;
> +

[Severity: High]
This cap only works if info->mss_now still reserves room for the DSS option,
which means the msk must not have fallen back yet. Is that guaranteed when
send_infinite_map is set?

mptcp_pm_mp_fail_received() sets the flag but does not fall back the msk:

net/mptcp/pm.c:mptcp_pm_mp_fail_received() {
    ...
	if (!subflow->fail_tout) {
		...
		subflow->send_mp_fail = 1;
		subflow->send_infinite_map = 1;
		tcp_send_ack(sk);
    ...
}

The flag is only cleared in mptcp_update_infinite_map(). The msk can fall
back by another path before this subflow queues new data. One such path is
the DSSFALLBACK call in subflow_check_data_avail(), for a MAPPING_NODSS,
MAPPING_INVALID, or MAPPING_BAD_CSUM mapping with valid_csum_seen == 0:

net/mptcp/subflow.c:subflow_check_data_avail() {
    ...
	if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
    ...
}

On the next send, tcp_send_mss() ends up calling
mptcp_established_options() with skb == NULL. That returns 0, so no DSS
space is reserved:

net/mptcp/options.c:mptcp_established_options() {
    ...
	if (unlikely(__mptcp_check_fallback(msk) && !mptcp_check_infinite_map(skb)))
		return 0;
    ...
}

The new code then fills the skb up to this post-fallback MSS. At the out:
label, mptcp_update_infinite_map() sets mpext->infinite_map = 1.
__mptcp_try_fallback() returns true right away for an msk that has already
fallen back, so nothing resets the subflow:

net/mptcp/protocol.c:__mptcp_try_fallback() {
	...
	if (__mptcp_check_fallback(msk))
		return true;
	...
}

At transmit, mptcp_established_options() does not skip this skb, because
mptcp_check_infinite_map(skb) is true. A DSS option is written on a segment
that already holds a full MSS of payload.

Doesn't that produce the same oversized segment that the commit sets out to
fix? With DF set, the IP layer drops it, and retransmissions keep the same
size, so the connection stalls in the same IpFragFails / OutOfWindowIcmps
way.

The triggering inputs come from the network: an MP_FAIL from the peer,
followed by DSS-less or corrupted data from the peer or a middlebox.

Before this patch the same state was reachable with a larger GSO skb. Since
this is the fix for that symptom, though, it seems worth covering here. The
later commits in the series do not appear to change it: send_infinite_map
is still only cleared in mptcp_update_infinite_map(), and
__mptcp_try_fallback() still returns true early.

Would it make sense to clear or skip send_infinite_map when the msk has
already fallen back, so the peer falls back on NODSS? Another option is to
keep reserving the DSS space while an infinite mapping is pending.

>  	skb = tcp_write_queue_tail(ssk);
>  	if (skb && copy > skb->len) {
>  		/* Limit the write to the size available in the

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
