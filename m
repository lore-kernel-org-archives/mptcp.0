Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591325;
	b=RQs0G3vXFHlt4q+/714DMRQyfr+WV7D26Ln8djs+SEBv7YdfNrJbatJot5o6nIa2uDWs
	 9E5Ctz1mdQbxh4FcMkxP8lXuT9Bmeohhuwe082tfn+MRrVEcktyEYAoOgjD9t6G68HZFF
	 voOpsFUykVWrInioumnYYm6sfBsHccriGahJZ4iISb78W6745Wf5stTR8rbjnUX+xmq0F
	 8HrnWtsp+O8mpBpHf1uRNKUgXlotnY+htuLWr7GPQSJKCefu+S3gBQMYB4wDBeV+DKIez
	 PE5pKbqRQ6/wF2ogw21MmaV1ovGggebsg3sYVcs4xIkXAG8sc+lpzTIMEwNE386cTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591325;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BqcSxTxcGYmWzPO74ZxE6y8yDArfX8Sr2oiwod4WibA=;
	b=MfRIizyrq1YHwa+ZxFys+4oIn5q3R6gieJU37S3gz5+gdtSfLsj5V2vLmJay+h0ucDAt
	 YzVC1SntdnG5V3M0jVPBF7d6fRBLkVfrDJMK3RhyRLR4WV4hI+2B0yw/u7Gr3DSAs05v2
	 bNGmuUIJAlZIYWk/rgR6kjX/TCzCscJT2cqYp6ecttpOo57Su+vnNTsb3vDOLlqXFssXL
	 95SKvhRP0lD7ESGpQ6WM02d3ArWEL11urGiIcsW7FhyVyBg4NQhsSDFdq90gsrFj/RdDd
	 tzp28eZhtXU9L8qPDxCag/8dYXCnRjTfqKpsOKB0NMZ7WK82ksFbC+sqbGUdvQe67+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zyr2BQBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDCE606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 21:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zyr2BQBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD5F1F0092B;
	Sun,  6 Dec 2026 21:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591325;
	bh=BqcSxTxcGYmWzPO74ZxE6y8yDArfX8Sr2oiwod4WibA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zyr2BQBkV2RXVHcv5wf1H6AwLa58c3cy8+8SP7rmR87a8KEy/j8QKwdBiCdFEgamB
	 fiOSITnpel75x8u2Bw0gBH5w+j9lr6H8UZL4ZIKTHGhaVLX8n8C4czjxQ3hrdVNrMg
	 NNyj0ufPE07w8unIhsL3q8OfljXG35uF3rc3O8Hgy0XBuhfisqUYxpJxXUg9an34jS
	 sTc9ERpi9OnWzn1RiR2bdXRjgFD+bYRLRzs4dIJJoGFMiJDgpnXfOUkDGasdRgf+Ff
	 7IgHjmbtYh+LRa/IjBRErrXlWjayWMz84IzoyzR40W97/Pcmbij+qjOy/3LthxJLq0
	 7GdBwQj99F/hQ==
Subject:
 Re: [PATCH mptcp-next v12 2/4] selftests: mptcp: sockopt: check app_limited
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 06 Dec 2026 21:08:44 +0000
Message-ID: <179659132459.3145.3133706729500972307@kernel.org>
In-Reply-To: <39dc13872c6eafe41d7919d32ff1ba9d6fe36046.1796455402.git.tanggeliang@kylinos.cn>
References: <39dc13872c6eafe41d7919d32ff1ba9d6fe36046.1796455402.git.tanggeliang@kylinos.cn>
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

- [Low] The commit message of "selftests: mptcp: sockopt: check
  app_limited" describes a kernel mechanism that the preceding commit…

--

selftests: mptcp: sockopt: check app_limited

This adds an assertion to connect_one_server() in mptcp_sockopt.c. After
a small data exchange, it checks that tcpi_delivery_rate_app_limited is 1.
The check only runs when expect_all_features() is enabled and
tcpi_delivery_rate is non-zero.

> rate_app_limited starts at 1 (tcp_init_sock) and is cleared only by
> non-app-limited rate samples. The preceding commit evaluates MPTCP-level
> conditions in mptcp_rate_check_app_limited(), stores the result in
> msk->app_limited, and calls tcp_rate_check_app_limited() on each
> scheduled subflow during push. This marks outgoing skbs as app-limited
> so rate samples don't clear rate_app_limited.

[Severity: Low]
Is this description of the preceding commit accurate?

struct mptcp_sock has no app_limited member, either at this commit or
later in the series. The result of mptcp_rate_check_app_limited() goes
into a stack-local bool in mptcp_sendmsg(). That bool is then passed
through __mptcp_push_pending() into struct mptcp_sendmsg_info:

net/mptcp/protocol.c:mptcp_sendmsg() {
	bool app_limited = false;
	...
	if (msg_data_left(msg))
		app_limited = mptcp_rate_check_app_limited(sk);
	...
}

mptcp_sendmsg_frag() is the only caller of tcp_rate_check_app_limited().
The call is gated by a per-subflow flag that is cleared after one use:

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
	...
	if (info->app_limited && subflow->check_app_limited &&
	    !zero_window_probe) {
		tcp_rate_check_app_limited(ssk);
		subflow->check_app_limited = false;
	}
	...
}

mptcp_rate_check_app_limited() sets subflow->check_app_limited only when
the subflow's transmit queue is drained, that is, when
sk_wmem_alloc_get(ssk) < SKB_TRUESIZE(1). The asynchronous push and
retransmit paths, __mptcp_subflow_push_pending() and
__mptcp_push_retrans(), zero-initialise info, so app_limited is false
there.

So this is a one-shot decision per sendmsg() call. Only the synchronous
push applies it, and only on subflows with an empty transmit queue. It is
not a persistent msk-level flag applied to each scheduled subflow.

Could the commit message be reworded to match the design described in
the preceding commit, "mptcp: track app-limited state in mptcp_sendmsg"?
The current text may be left over from an earlier revision of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796455402.git.tanggeliang%40kylinos.cn
