Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858173;
	b=wAf45e1ThujXKBfyX1IX7fjDf863ZdmDJeLat7XWIiaDN6hIfRCyu+UjXDr8/+yJCc00
	 DRENyWerzj5lVDxMnRIZ74GyU5vkqI5ZrxgOKsSmtEqExHXkwiH1m4y5n4O+R8PYhkdLv
	 GJWGkIHkQ0weZT2ii1riDLHJqnnaXJ/plZp8le+EeQF1BF66uv7Z2qJK0U/KoPsACe5Ov
	 NdGTdAS+RYTcDeeM/g76n37tk0IwQovcsDXrB293smeU27Ofg0PWDje8wYMCqeBPZwj2E
	 HuCIF+8u1uza7h6/ODXtO4JHNjMAm4+WUvJPJuogbH9uiewheoWuFHcyUoQgAnsjERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858173;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SSmCdIGDP+xtI1EkXYV2rRa130IR2/DTJVxjehgv1+c=;
	b=uNKUMrAfXd3FY6hxuEn/UO+bSORAPTw1y10pRKBbAL54bIEd31lfe3Oj8Wlw6c8CDDDr
	 73v+XmbCSU187A864Ninjw6MMdfAaa6jg6QfYhFqBuogBdhVu6/UnlMTsojS+42kizdHh
	 rY28/SJHZvUeL0UmWrANpKZia7AOkD/Li6J++lF2G1XkTnxFTXx0Mo8T6J43L32zy6LHl
	 NPpQVB02qUBBe20+VE4hJcA81rCimk5l2625rufeBjVcGLCLbKBWNyAx5MdozrvBlTduH
	 h1muVetTSs2ywLATJNcjeJQeOUUFclm5eXZC3WomhtoqLfcg+qiV1PB7dyzaFV8rPaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnuUtYkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0D1606A325
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 23:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnuUtYkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3071F0092B;
	Wed,  9 Dec 2026 23:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858173;
	bh=SSmCdIGDP+xtI1EkXYV2rRa130IR2/DTJVxjehgv1+c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RnuUtYkEpMzRdO5+5b3rV0IUu6WFtNmjoeFTNkWeczvbG6MtnNqLL1GchJjEX+cni
	 6SYoubZ5Q1g4J9VjqO3xMNvjyrLgdBZDobvSrMEXMQL5CkvlDJ51ykCD/1wpqB4lJ0
	 +0BuZuF07DW2g44eXj+AuqT0RCpZ/Y6Mvd5zp2ibaDP4sTsDIFHcZ0/U9YtLcE6gdW
	 5jltYk4cCfC6G/NJK858bS4OuQQcc1KNpQBwVzZz3+kJdzggfl+zP0BvLcvwN6L6Gw
	 i4J4ziNWaBxlqet4ozpFPbY1301ctlWoGADjL5K6RV4RGVf183wE3pve8fr0wF9moQ
	 zwGCKbhE1Uc9g==
Subject: Re: [PATCH mptcp-next 4/4] mptcp: fix out-of-window DSN check
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 09 Dec 2026 23:16:12 +0000
Message-ID: <179685817278.3145.2498358609166311837@kernel.org>
In-Reply-To: <ac9adea7f5a446f9779f2eb517c6af9b431a9452.1796720923.git.tanggeliang@kylinos.cn>
References: <ac9adea7f5a446f9779f2eb517c6af9b431a9452.1796720923.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gets the old behaviour of
  mptcp_data_queue_ofo() (net/mptcp/protocol.c) wrong in two ways.

Pre-existing issues:
- [Low] Baseline decision: not reported (pre-existing, debug output
  only).

--

mptcp: fix out-of-window DSN check

This patch changes the out-of-window test in mptcp_data_queue_ofo().
The old test was the signed comparison after64(end_seq, max_seq). The new
test is an unsigned distance comparison against msk->ack_seq. It also adds
a !after64(max_seq, ack_seq) guard for the case where rcv_wnd_sent sits at
or behind ack_seq.

> The check also misses the transient case where
> ack_seq overtakes rcv_wnd_sent, leaving max_seq at or behind ack_seq.

[Severity: Medium]
Is this an accurate description of the old check? before64() is defined
as:

static inline bool before64(__u64 seq1, __u64 seq2)
{
	return (__s64)(seq1 - seq2) < 0;
}

So the old after64(end_seq, max_seq) drops the skb whenever
(s64)(max_seq - end_seq) < 0.

Let max_seq = ack_seq - d with d >= 0, and end_seq = ack_seq + E with
E >= 1. Then max_seq - end_seq = -(d + E). That value is negative whenever
d + E < 2^63. So the old code already dropped these skbs, except for the
same 2^63 wrap.

The new !after64(max_seq, ack_seq) clause seems to be needed only because
of the new unsigned formula. When max_seq is behind ack_seq, the u64 value
max_seq - ack_seq is close to 2^64. The distance test on its own would then
accept everything.

Could the message describe this clause as a guard for the new formula,
rather than as a fix for a second bug?

> The distance test catches DSNs arbitrarily far ahead of the window edge,

Can a DSN really be arbitrarily far ahead here? The only caller,
__mptcp_move_skb(), reaches the OFO path only under this condition:

	} else if (after64(MPTCP_SKB_CB(skb)->map_seq, msk->ack_seq)) {
		mptcp_data_queue_ofo(msk, skb);

That limits map_seq - ack_seq to the range [1, 2^63 - 1].

The wrap this patch actually closes looks narrower. It needs
end_seq - max_seq > 2^63. Write M = map_seq - ack_seq (where M < 2^63) and
W = rcv_wnd_sent - ack_seq. The condition then becomes
M + copy_len - W > 2^63.

That requires two things: a 64-bit DSN chosen by the peer that is close to
ack_seq + 2^63, and an skb longer than the announced MPTCP window.

Could the commit message describe this trigger, so maintainers and stable
backporters can judge the real impact? The code change itself looks
correct. When after64(max_seq, ack_seq) holds, it accepts exactly when
end_seq - ack_seq <= max_seq - ack_seq.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 135dacf23325d..1e0fceaf7d323 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -316,14 +316,17 @@ static void mptcp_data_queue_ofo(struct mptcp_sock *msk, struct sk_buff *skb)

[ ... ]

> -	if (after64(end_seq, max_seq)) {
> +	if (!after64(max_seq, ack_seq) ||
> +	    end_seq - ack_seq > max_seq - ack_seq) {
>  		/* out of window */
>  		mptcp_drop(sk, skb);
>  		pr_debug("oow by %lld, rcv_wnd_sent %llu\n",

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch. The
arguments to this pr_debug() in mptcp_data_queue_ofo() are:

		pr_debug("oow by %lld, rcv_wnd_sent %llu\n",
			 (unsigned long long)end_seq - (unsigned long)max_seq,
			 (unsigned long long)atomic64_read(&msk->rcv_wnd_sent));

On 32-bit kernels, the (unsigned long) cast keeps only the low 32 bits of
max_seq. Doesn't that make the printed overshoot wrong? The %lld specifier
also prints an unsigned difference as signed.

The drop rule now measures distance from ack_seq, which this message does
not print. Should the message print that distance instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796720923.git.tanggeliang%40kylinos.cn
