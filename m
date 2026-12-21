Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860324;
	b=ER0DXuB7Vynev810KnCbbm2fdrGr9qiephkbp668gtIL2Kq0na0t5FzZkc49BxZjBLWs
	 hR8LWoCQ8HUqykBDfjPy9h+dbyOkBbuVJRuwI+YBin1P+01m2eSgRcF8WDUkPlFSC8oJl
	 MnflU+UyX0PmMMbTrV//61Fx+IcWdm+AR9dW/CuSlGE6oASqps9DoBpaFKr265P3JGoTj
	 pxUqAm4DVqvZ22WqVCjlyNW9CPeTq+hTZj+amuNO25duiJnE+KUeyFYtcEjQBTyiQ2Dcl
	 Qh4y0+NscbQn7QcvnLHNTT9SUnzX0pfKQ5jcS4H5YC5uXKSDvkZsN3QJCQe6Gm8sDAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860324;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YCDkl207sYTWBZ5o/Pzguw+KhC3GVSF6De4VSzB4kDQ=;
	b=F3juEjT8mW0rXTOBGZrFYAtlW9vV5Y4RGIKry+1rkqL3XV3TlukHlWoiP15/G/gb0R/R
	 NJS6lMw9nhJR+0uSoi3IFqZ0sSv+o6SbucbVmpQETIHURAF0NU09bXt7hblzbDatyZRxm
	 GKHzP+vwnP3fwP7k82wt+ZMHXdpHgfFfUycp0ImZ7FO4iWb95fibvXWPJLfmdrG38aGpE
	 3TLekOUq2hDOjFZEeTzELXO8DSzj3fBFaZAFSRKj3FzXU/NeVzKp8ggOwX50u1p0vu7th
	 T0V0SafNMQdQis+bnNY1ZWlsivGH+V/JLMOGIPPIpH+25cL2U+6v40yWyY/oKwTmxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5iEz+IH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A510606A6AD
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5iEz+IH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB161F000D9;
	Mon, 21 Dec 2026 13:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860324;
	bh=YCDkl207sYTWBZ5o/Pzguw+KhC3GVSF6De4VSzB4kDQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X5iEz+IHcgUuyZkSxpEdptMFWJaP1WE1AQ0hujDoZj0fBQcwtN+CwvWX0r/xc/GtN
	 3Y2mY69XrFnaEIWb38jOY8aA/6u1aYBT/FN4Ycy85NDyWxe7Nwx4iDAH6WzH6fM79A
	 LJZNYbCUU/54KElkVgRFrmd640fdJzBqTtPWmEtodr2skl13kSUpbCpagLpWnlPxBr
	 XaSve/jRQ6uh9AgGKWUgsdgoHMJ8/NdgbwLEtaUY0A9fP1IdJSnk1HFRRaPSMs4WXv
	 suY3fHC/PoUB+Z/Cju1vTRXdJYmDcN/Ngc1uhuNfDWYYU3Et+X6VBE6wWDQ0ENdnUz
	 mq8+W69KRZ9kw==
Subject:
 Re: [PATCH v17 1/6] mptcp: use local variables tp and subflow in sendmsg_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Mon, 21 Dec 2026 13:38:43 +0000
Message-ID: <179786032366.3145.7530098260991646224@kernel.org>
In-Reply-To: <10cd56cbb1b3fad6c1a80ce1b1f11b03b4dde053.1797725557.git.geliang@kernel.org>
References: <10cd56cbb1b3fad6c1a80ce1b1f11b03b4dde053.1797725557.git.geliang@kernel.org>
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

- [Low] The commit's author identity and its sign-off identity use
  different email addresses.

--

mptcp: use local variables tp and subflow in sendmsg_frag

This commit adds a local tcp_sock pointer 'tp' in mptcp_sendmsg_frag()
and uses it in place of the repeated tcp_sk(ssk) calls. It also uses the
existing local 'subflow' in place of the remaining mptcp_subflow_ctx(ssk)
calls. No functional change is intended.

> Suggested-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author and sign-off addresses don't match.

The commit author is:

    Author: Geliang Tang <geliang@kernel.org>

but the only sign-off is:

    Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

The patch body has no in-body "From:" line, so checkpatch.pl reports
FROM_SIGN_OFF_MISMATCH here.

Could the patch either add "From: Geliang Tang <tanggeliang@kylinos.cn>"
at the top of the body, or use the kernel.org address in the sign-off so
the two match?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797725557.git.geliang%40kernel.org
