Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953627;
	b=TvLL4T86hBPcuMtcHOH/Kkq0bBsuti7bqMP2KSn+inFIS9ssYUhfV3IXTq2zqMn+lQZG
	 O8g65xnV4XXcrQ5tT0h/vemtjHc4c/MyOYlNuJg397B4skBEUJHtrE8CCOvJTGno0YT5Q
	 6vzOAsZQRHajXQNux1k7ozlq5Z6bCpq5cPhf9iQJ9509dZrLdNGR6lkQbywG3+2E4yaJl
	 ZoTs7R8WZMndrt225FzxYCRB/TC+41gc8L2TStpLgB8x7oDhl3KMx/jkK4mUaZurE3FdA
	 iabgK7v/eDdkmHmVnAXdYKL34Kw1ZHIS2jhUFG5p4n8flk3wILSCnsk5w1gQNWzIvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953627;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FIz++9hjArZvu55dvZeLFiSmJspN1EzVX7UzggcvO8Q=;
	b=oUv5VDRwtXmNGK6AMGe+Hbazj4c3xaGZj9yIq8uQCASuHYmf/Fnwb5QFNQeYlF3gSQl8
	 a2zXoCVw6Hhl40khItBXx9Lc9YJzmN3VmLLZMsIOkN65XXezQ7RgwO1Wy+LdSok9W6Y5g
	 QJNv+psHoU0CnQ3UjgMbPp7sGdVGxutB6Qs95T/Ddo6g3duppIdyNTRppQWvq7Z4jr2XR
	 derEeYVTTsYzdNueJv8v0ocX0w0ofZn92br7Yn30sao1vSN1KZ0TODACVtBWHmx/h4yeh
	 OJvZ1VnCOVSvgBswc7q248u2cBREDKGVTOmb+QkHZRDTJ8K+5GV8suhQoHiL+sqBVDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am1GP01J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B1F606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am1GP01J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD111F000D9;
	Tue, 22 Dec 2026 15:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953627;
	bh=FIz++9hjArZvu55dvZeLFiSmJspN1EzVX7UzggcvO8Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Am1GP01Jtij/0gQ2I6+wuSfZuhaBswdMOAd9T18Q6cTzUTbiXOa6j6/S9KwBBzmFn
	 DC4rdKBRhVwW995a5SXrEHLqOac/s3rob+NsKnDTJvEs1RB5L3g4OVgZPI0RNa2elM
	 hlqD64zX9VUPniqnvlL36YumJRxqzebfC9+7dYahFpWhEJ5tdogCdIpQXWRdzSD5WA
	 ermpogzJe3CFWYl1ES7AcOK6mWB0a8p2CIlSpGNWH4jv/e71QSJt5lguRWbKqIEOgr
	 TY+8QKKFqnbhFN0VL0WjT34Wba+aEG5iO2Mu9bPUPsToq/hh8DkAqiYA9FmQuRI5oc
	 1j0nB4sjdO6Bg==
Subject: Re: [PATCH mptcp-next v18 1/7] mptcp: use local variables tp and
 subflow in sendmsg_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 22 Dec 2026 15:33:46 +0000
Message-ID: <179795362696.3131.13824507973903126538@kernel.org>
In-Reply-To: <bd6f6c23d57f5f6974872812d5cc63cd877771a5.1797818330.git.tanggeliang@kylinos.cn>
References: <bd6f6c23d57f5f6974872812d5cc63cd877771a5.1797818330.git.tanggeliang@kylinos.cn>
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

- [Low] The commit author and the Signed-off-by address do not match.

--

mptcp: use local variables tp and subflow in sendmsg_frag

This commit adds a local tcp_sock pointer 'tp' in mptcp_sendmsg_frag()
in net/mptcp/protocol.c and uses it in place of repeated tcp_sk(ssk)
calls. It also replaces the remaining mptcp_subflow_ctx(ssk) calls with
the existing local 'subflow' variable. There is no functional change.

> Author: Geliang Tang <geliang@kernel.org>
[ ... ]
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the Signed-off-by address
don't match. The author is geliang@kernel.org, while the only
Signed-off-by is tanggeliang@kylinos.cn.

For this case (same name, different address), scripts/checkpatch.pl
prints:

    WARN("FROM_SIGN_OFF_MISMATCH",
         "From:/Signed-off-by: email address mismatch: $sob_msg\n");

checkpatch doesn't read .mailmap, so the existing .mailmap entry that
maps tanggeliang@kylinos.cn to geliang@kernel.org doesn't suppress the
warning.

The other patches in this series have the same mismatch, and no later
patch in the series fixes it.

Could you either add an in-body "From: Geliang Tang
<tanggeliang@kylinos.cn>" line, or change the Signed-off-by to use the
author address?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797818330.git.tanggeliang%40kylinos.cn
