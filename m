Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343766;
	b=vb3SstPgT72efvfjTarLGsqYuaEHlf3+MR6kg74YFz0aw9fFm0TXLjDcDkkUE9dqMLPb
	 hv48y9LmJsohnwPK6qKyJxNAA2qI3yh0V5bpnCHqgcIpoEYCqePMycKnSfV4v8h+GXrgK
	 0IUZRkHmF4+HxJEYbMiAz/2jpNfB5SLHz/Jj/ZQbtW0OQDX3aJqBC1wF+K/fChyw9z1iY
	 Jeh6EdnjmXgNfNx/buOrp+TlcQpdjJnPDkVjcR7GDdKrGsSH2noXt6sLqwtcbr0HfTahq
	 /NndDHYhMNmtWfWw0dAJOVOyZ9GR6pclI5CLbvyFmXi8ghwc3W8eTx5VcAgwW9pijfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343766;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MoUOtdB5fhTuZfB3o94b+3sODt4qVV4GC3jDPtD2ro8=;
	b=fglF2SJ5T5DeKNh7RVLi/HnkCQdIHuqlhc9nLSCNenJu/ORfgZSuHeaQvUK+vghXOBiK
	 qC1faD6CWnq81Ngx5ycBLcQ1N6Q5gP5LPB6mN7izf7ZaJ/awlqR4aaqTsoWxGdole9h3r
	 K1qlu52aV+gngyazNL0pZcJJ5b6DOwLT7BXqm72Rpi4uQmV9DE8LBra9otzWynx4amPV7
	 fKt4QvsjdrQmcAcsVBmcIQJFZ2nCh7kf8muo6vADy6XNH/QJGh3QJNdnSExncM1nvv6PN
	 TTQDXTWgYkN4R8TSqB69sCuEZOhmiRb8wjao9ueyuzLvdWJDEVQ3oTMg46FLxFMS9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9SJ155O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E9C606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 00:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9SJ155O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1683A1F00931;
	Fri,  4 Dec 2026 00:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343766;
	bh=MoUOtdB5fhTuZfB3o94b+3sODt4qVV4GC3jDPtD2ro8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I9SJ155Oat1TvsK+Yw+RvfsxliKiUuGLUtBPXaO64dTICaF1oaVro2QpAfq8EKDC1
	 0lLNecFgNCFdJNZ1OryXWUd4fLgyM8h1SlGWpxz2/JU2blZjXbJ6D1su4hgI7fiGIR
	 zReA8juF2IMQwmVuYvou4PssZs1vITe4dqhKGIbCfEEwsDvCeplumUookaIydfZUwi
	 K+3mZ0LhOCh1WqKgxPYF/YbbvjPcyGjFGI9xWEBlPlutBTn5hySbId8MHvmiXUlUQb
	 fz5BAl9+lQpKdmBXJMWOoi9H+h8Xf7u1gch8I0OVDg21aKWeommjFOFJpoRdxXeg/C
	 YkhZsK04ELySQ==
Subject: Re: [PATCH mptcp-next v30 7/9] mptcp: encapsulate CB DSN field access
 with helpers
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 04 Dec 2026 00:22:45 +0000
Message-ID: <179634376566.3143.15379675818535815503@kernel.org>
In-Reply-To: <a62151eaae7d1fa65cc7fa003672b6fbfec21329.1796202728.git.tanggeliang@kylinos.cn>
References: <a62151eaae7d1fa65cc7fa003672b6fbfec21329.1796202728.git.tanggeliang@kylinos.cn>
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

- [Low] The commit's author and its Signed-off-by use different email
  addresses.

--

mptcp: encapsulate CB DSN field access with helpers

This commit adds two helpers, mptcp_dsn() and mptcp_end_dsn(). They return
the start and end DSN stored in the MPTCP skb control block. Direct uses of
MPTCP_SKB_CB(skb)->map_seq and end_seq in protocol.c and the
mptcp_rcvbuf_grow tracepoint now go through these helpers, so the CB layout
is easier to change later.

> Author: Geliang Tang <geliang@kernel.org>
> [ ... ]
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the only Signed-off-by
address are different:

    Author: Geliang Tang <geliang@kernel.org>
    Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

checkpatch.pl reports this as FROM_SIGN_OFF_MISMATCH ("From:/Signed-off-by:
email address mismatch").

Other patches in this series, such as "mptcp: drop the
mptcp_ooo_try_coalesce() helper" and "mptcp: remove CB offset field", sign
off with geliang@kernel.org.

Could this patch be signed off with the author address? Another option is
to add an explicit "From: Geliang Tang <tanggeliang@kylinos.cn>" line to
the submission, so the author and the sign-off match.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796202728.git.tanggeliang%40kylinos.cn
