Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637443;
	b=oU1GxE4/zY7JE0gtTVcKFCxuwKnYaUmTSOvv77u4geIxTVUYr6TtbR9NSjBnD2X8St6J
	 GULAyWGUTc6J0OSXhwHd//KLuokz02RG8Wq2jEdfZmrEtDfgluHzQn7kQc8720gSRLu7U
	 esj8Wm9hXcQpzyXGnhC+wrybMjt7KNTsAYv+pqNTw5xNz6kGvaqcD5Ezw8jNg4S2u35Pe
	 aWCZHdbQqMwtScjHyzHyMNtXvGprA3WLNgKJbwzBVNWBqbK7ocWGUS+ohUS6gZ/xteSW5
	 Xp5dsI7b5jGKDTObwuiXAKSPuMBubm9FepkHH2T6Hn31p/G+PZYmAtmfsWjTYypKPmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637443;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LcrBTXyEmGuiHAnZ6rc/IIpWOVwNJ6VkuB+vpgFPhDY=;
	b=xFPTrEOzn7byWW3AbsE1Da7VD8ftybP9NGr23x35whCszLiHt1wQyJbrzV3I2xHQ9hAz
	 pyqPz9D+vzI1IwUNy6GmGlsJuBJbsJNvb6WkoVcyLqQNOfxJ/xglp5DY8UKHWbZEvoQkV
	 9Q8yLmaQpRRQ61t5lyEyuBbwMfW8F8YcNlztSdef3vDa3YREX09Rgq7/mwF6+x58eCnqi
	 Vsq1LeOs5k01RRDJyzGfHJGop/Rc4i6LgEzQhd7LV0j7iZ+YmOvJwkQ/uNVVG+nXfY3/g
	 qzjjRxq2ZtNjYD+HDZgRJ1+6YI8XLGyVZqifl8/bNo3nPzNGdMwl70A2A+hWZxAIRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNcdWdCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25260606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 23:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNcdWdCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0B791F000D9;
	Fri, 18 Dec 2026 23:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637443;
	bh=LcrBTXyEmGuiHAnZ6rc/IIpWOVwNJ6VkuB+vpgFPhDY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LNcdWdCQd8Uhj9bDXVmn9iG2+5ZiNa5dR1OfJ3kxCoMfAR5Vz8c1Sevs2XRJN8QfB
	 3MLz3doqb6/XUOJpLfJEntWjL2TaW8/UY9B6KQesTR+UOGrGZKnGeELlIMPqbASydi
	 aRbAxc1sVGgLpuSPq+q9eKvNkgXuWCCaqeqx1kTw7QysC90JZhSWA0JDthuQPJtR4K
	 R3i1WWLdkW4QNXLBsHHWnLU25sYRATu9OJ9G5R3TghEFU8J3Odjik/xHHvDTvyYzcp
	 63P4i4as39MWNtTuEz99zLWOj/A3IA5re6ooOxy/dTMu/oQVRoqkmJmpwWemXb5cI5
	 5pbkiMGC0IkXw==
Subject: Re: [PATCH mptcp-next v5 3/3] mptcp: options: reset parsing in case
 of invalidity
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 18 Dec 2026 23:44:02 +0000
Message-ID: <179763744240.3145.3857245601924594003@kernel.org>
In-Reply-To: <20261217-mptcp-mib-inval-opt-v5-3-5a1cec2f9c9c@kernel.org>
References: <20261217-mptcp-mib-inval-opt-v5-3-5a1cec2f9c9c@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch changes what happens when a suboption fails the
  combination checks added in f34e22f63cde89.

--

mptcp: options: reset parsing in case of invalidity

This commit makes mptcp_parse_option() return false when an MPTCP option
is invalid. When that happens, mptcp_get_options() now clears all of the
status parsed so far and stops parsing. The intent is that packets with
unexpected suboption combinations or invalid sizes lose all of their MPTCP
options, which would likely lead to a fallback to TCP or a subflow reject.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 530ee6e6e38a1..ffe800d500714 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -481,9 +476,12 @@ void mptcp_get_options(const struct sock *sk, const struct sk_buff *skb,
>  				return;
>  			if (opsize > length)
>  				return;	/* don't parse partial options */
> -			if (opcode == TCPOPT_MPTCP)
> -				mptcp_parse_option(sk, skb, ptr, opsize,
> -						   mp_opt);
> +			if (opcode == TCPOPT_MPTCP &&
> +			    !mptcp_parse_option(sk, skb, ptr, opsize, mp_opt)) {
> +				/* invalid option, drop previously parsed opt */
> +				*(u32 *)&mp_opt->status = 0;
> +				return;
> +			}

[Severity: Medium]

The suboption combination checks in mptcp_parse_option() depend on the
order in which suboptions appear. Could this change turn packets that RFC
8684 does not clearly forbid into packets with no MPTCP state at all?

For example, the MP_CAPABLE ACK check only accepts RM_ADDR before it. The
DSS check rejects an MPC or MPJ that was seen earlier:

net/mptcp/options.c:mptcp_parse_option() {
    ...
	case MPTCPOPT_DSS:
		/* Can be used with a restricted number of other options */
		if ((mp_opt->suboptions & ~(OPTION_MPTCP_ADD_ADDR |
					    OPTION_MPTCP_RM_ADDR |
					    OPTION_MPTCP_PRIO |
					    OPTION_MPTCP_FASTCLOSE |
					    OPTION_MPTCP_FAIL)) != 0)
			goto invalid;
    ...
}

Take an MP_CAPABLE ACK followed by a DSS. Before this patch, MPC_ACK was
kept and only the DSS was ignored. Now the whole status is cleared, and
subflow_syn_recv_sock() falls back to plain TCP:

net/mptcp/subflow.c:subflow_syn_recv_sock() {
    ...
		mptcp_get_options(sk, skb, &mp_opt);
		if (!(mp_opt.suboptions &
		      (OPTION_MPTCP_MPC_SYN | OPTION_MPTCP_MPC_ACK)))
			fallback = true;
    ...
}

The same thing happens with an MP_JOIN ACK followed by a DSS. MPJ_ACK is
dropped, fallback is set, and fallback_is_fatal resets the join subflow.

On a RST, the MP_TCPRST check accepts only FAIL or FASTCLOSE before it,
and not DSS:

	case MPTCPOPT_RST:
		/* Can be used with a restricted number of other options */
		if ((mp_opt->suboptions & ~(OPTION_MPTCP_FAIL |
					    OPTION_MPTCP_FASTCLOSE)) != 0)
			goto invalid;

So DSS + MP_FAIL + MP_TCPRST, or DSS + MP_FASTCLOSE + MP_TCPRST, used to
keep the MP_FAIL or MP_FASTCLOSE. Now that signal is lost.

Two ADD_ADDR, MP_PRIO or RM_ADDR options in the same packet used to keep
the first one. Now none of them are kept.

Linux's own sender does not appear to emit any of these combinations.
mptcp_established_options(), mptcp_established_options_add_addr() and the
mp_prio path all avoid them, so only non-Linux RFC 8684 peers would be
affected.

The commit message says:

    Receiving such invalid options is suspicious: either this is coming
    from a buggy host, or an attacker.

Is that accurate for the cases above?

The v5 note says that for duplicate options "the RFC doesn't say how to
handle them, and Linux never sends that". That note is below the --- line,
so it won't end up in the committed log.

Could that note go into the commit message? It could also describe the
possible interoperability impact: TCP fallback, join subflow reset, and
lost MP_FAIL or MP_FASTCLOSE.

The commit message also mentions "use of invalid sizes". However, a TCP
option length below 2, or one larger than the remaining header, still
returns early from mptcp_get_options() via the checks just above. In that
case the options parsed earlier are kept and MPTCP_MIB_OPTINVALID is not
incremented.

The v5 note says "As with TCP, the options parsed before a TCP option with
an invalid length are kept". Could the commit message spell out that
distinction?

>  			ptr += opsize - 2;
>  			length -= opsize;
>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c%40kernel.org
