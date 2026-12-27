Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355463;
	b=EInpFLHDT6Xx+JLoLk6PoS+7vqK052IUvNhsAyxNs+qr4vyu4uFafhH6zM5Gr7UM1JMy
	 UhmEwTppcgHx4AjBD/Xre+u01zDILfh75CyDXM2oke0SAbGqsQssF/NbhxMKMYxKJsOjO
	 DQL/dv+iNEJ4bdFl15kATpOTO9hf4t1FzSJhuHYHMch2LpTrxYadaBGBNuRY5Pmt6yHAZ
	 sAP5Xk9J5v5yIRHJMgs0688Ana37MW4dTUnIRs64aV1UoiCxuXj2Qhv6amTroK+xLwnme
	 hdOYxE2QQNmEyST2uhiHVkVgjMBYVLs+gdsdUC+Ih6c/jG4LEQkNxNSjGvllnMKcNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iA6351vxJhtFD8QSvM7vp9qj/7yoJ08ng6V0ZhSXeyk=;
	b=QjvgTcXeg+dpFD9CneR3gqTb6MYPhnodX6qoV7e/8/3nkVlIgu+AZjhfl+7+2ZNvRiCH
	 W+6Y//A/CGKESD7te7gClFgXoZsN4nynGp2olAKsmPYTGX0Ny2DIRW9aV3hyyjTq8Ydou
	 X+ANO1+TlSvPax7or1o9lUNxkBWV9zfhZBSnR1SaAa8hsErRN0ZX7s5b4z1im/+9sXNdl
	 4ZHbGylHyWiB+aV4wzuWJV5+ZVudBhxdfb/+6250tzm4crRYO7SftO8hIc7/58pVSWt3b
	 tfnXoV6RJnde06vzs+bYndxkqvZoXD/FPUDbx/6uJFtwiDajrOPfQD/Bm8fGfny3REA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TudcmMsi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C81C606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TudcmMsi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C011F000D9;
	Sun, 27 Dec 2026 07:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355462;
	bh=iA6351vxJhtFD8QSvM7vp9qj/7yoJ08ng6V0ZhSXeyk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TudcmMsiIcHjOJnYBDAA/ks2Ilwu6EEKgXSNj+69szB5HXl0vBRcxX9ahp332nLEo
	 E5TFQEsgGwHU6V7KdGBRK3k4BJPc7pz5gTngbbcW/bo+0o7its2uk9tF9XH8vdo5OB
	 FU3SpN+pdToB7ZjnOx/kzOUQz/63683wNEbhvtjKxZFjJEue5hqq8NU0Yafw855fmx
	 XN+aJ/Deyyj/GAbTf0YUWF+G1Fk1PEFpejxNlLUiQKDKMorMFwSXgCW4umDiQKTOQu
	 9nIks2LENPeH7tjjD+4KWUNOPsstXRchOwcErKsKdaPE6rmIsWd8BJTq80784bM8dm
	 IAf26jDRluUZw==
Subject:
 Re: [PATCH mptcp-net v3 04/19] tcp: fix torn CC ops when cloning a listener
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:02 +0000
Message-ID: <179835546209.3131.323605520306033551@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-4-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-4-1a7bf2a84b41@kernel.org>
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

- [Low] The backport note in the commit message points to the wrong
  patch.

--

tcp: fix torn CC ops when cloning a listener

A listener is cloned without its lock, so its congestion control can be
changed during the copy, leaving the new socket with a torn icsk_ca_ops
pointer. This patch reads the pointer from the listener again with
READ_ONCE() in inet_csk_clone_lock().

> This issue has been found by an AI code review agent (Clashiko), while
> reviewing the previous commit, and confirmed with a debug patch
> registering a congestion control allocated dynamically, as with BPF.

[ ... ]

> Note for the backports: same conflict as with the previous commit.

[Severity: Low]
This isn't a code bug, but does this backport note point to the right patch?

The previous commit in the series is "tcp: ulp: deny espintcp on a former
listener". It only modifies __tcp_set_ulp() in net/ipv4/tcp_ulp.c, and its
note describes a dependency, not a conflict:

    Note for the backports: this depends on the commit mentioned above, for
    unhashed_state. It is not in v5.15 and older versions.

The conflict that applies here seems to be the one in inet_csk_clone_lock()
in net/ipv4/inet_connection_sock.c, before commit 55250b83b02a ("inet:
reduce inet_csk_clone_lock() indent level") in v6.15. It is described one
patch earlier, in "tcp: ulp: fix torn ops when cloning a listener":

    Note for the backports: before commit 55250b83b02a ("inet: reduce
    inet_csk_clone_lock() indent level"), in v6.15, inet_clone_ulp() was
    called from a nested block: the new lines have to be added just before
    this call, with one more tab.

When backporting to v5.15 and older, could someone following the note
literally conclude that this fix also depends on unhashed_state, and skip
these versions? The added line does not use this field:

    newicsk->icsk_ca_ops = READ_ONCE(inet_csk(sk)->icsk_ca_ops);

Could the note name the intended patch by its title, or repeat the
explanation about 55250b83b02a?

The "while reviewing the previous commit" part has the same ambiguity. Could
it also name the patch that was being reviewed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
