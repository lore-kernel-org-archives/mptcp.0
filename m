Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482554;
	b=fwfNz8937H77YCEb8DGhP17qI3iJgL8EsgpxHiecrxtzRZspUFjrzNel2NQACKor5Cup
	 fqobr2GZ9SzRfoC0ugODpKcvEmTaEFove0MOQ5G8/HqLnoHYYQargoYziluCcKhdC+4tp
	 w/1jJLkOyb6XOBEHFDapjuxRW2pcEzuc8T0Kn3EWVmiytJez54xTcN2dbbbF9PjPKJpdU
	 X7XSeGy1wOAZ9qBwtZcxQJktcKAc8XDyF/LWjElzPk1jNAZnCoTMysBw1WN2G+q5Y+S9p
	 wNrlCH0ZkuTpEncXg6wHhzWeoX3ksb9k76Xq/w7feKZXz3Xt8Z00JAU5lWYxyd5qwTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482554;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=M5p0/ng4J3UWEVYd/CNc54VXnjtwDUXHgjexTWMmvU0=;
	b=IIF+nAtTji/YFgpfJU1YbkmpB11+FskDksXLjHZSTzC9qpgrENlPGG40s5Ohpc48lp8M
	 DEciEyPsRp6Lo4eSsxCOyHeoFFgYd2q4cqyU/vf/g5f+8sDmQG3CevfZIrRFeE1+fxCzQ
	 AJGBiUq6GXC5eS0S3eS/SZeJOSnd2ljHV38p0HQofUNRTZOeKJrX4exPODF9jNyDhs6EK
	 xpdphadxFiJPReF0fFFDWtePu6BUyyncdcZJk/fpmu3YcaQlU5zSihh8Ow6t0/vQ3NjyH
	 12SNE1uI/l4ZPj+7Wv/EFN1quuX3cpu2ch83Il5y/fHp878Dm9B4M2u5+TJWKyHHUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXDSdNVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34485606A31F;
	Mon, 28 Dec 2026 18:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXDSdNVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FACD1F000DA;
	Mon, 28 Dec 2026 18:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482553;
	bh=M5p0/ng4J3UWEVYd/CNc54VXnjtwDUXHgjexTWMmvU0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MXDSdNVWQCHmzwcLq7naMfppjgpcE8xsgfF3Ho+6LR3ArXhwdNuo6MykMVsbI9R7p
	 hv6M6l9WmSh3F4pa3FzRrhKDtwuNGg8EuWeN3lb2f+GiZrvUZwhAORGFRcNapDZtT2
	 k5gH1EJjpnMYl3Qhk0FMXalELdhqx94HE2q9jjT0tvR/m0QIPg2d9ZbcbNkupDea/i
	 qkqQdKxC0RPUs7+TUyrn12U6WIAr7YjLuEFH5COhS3MdKl1IUmL3Z97VWjJwIqt4Ox
	 oxdT+S9hQOLolGpfo/LG5vVMjklOCvJRpeD2fxbvzRym7/TcfSIbcmhC9kK/Sv06q6
	 bYqjcmOjVozVA==
Message-ID: <530197be-04bf-4658-9352-c5afa5414870@kernel.org>
Date: Mon, 28 Dec 2026 19:29:09 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH mptcp-net] mptcp: reset sendmsg info when switching
 subflows
Content-Language: fr
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 mptcp@lists.linux.dev, stable@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261228091507.92230-1-zhangminghui01@kylinos.cn>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261228091507.92230-1-zhangminghui01@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Minghui,

On 28/12/2026 10:15, Minghui Zhang wrote:
> __mptcp_push_pending() shares one mptcp_sendmsg_info for all subflows.
> mptcp_sendmsg_frag() updates mss_now and size_goal only after the
> __tcp_can_send() check. If the next subflow is no longer sendable, it
> returns -EAGAIN before that update. mptcp_push_release() can then call
> tcp_push() with the previous subflow's MSS and size goal.

Thank you for the patch!

I don't think this can happen in net. I added a note about this comment
from Sashiko in the v2 of my patch [1]: the in-kernel scheduler picks
one subflow at a time, and only if it can send. If the next one can no
longer send once it is locked, it can only be in TCP_CLOSE, where
tcp_push() doesn't send anything.

But it can happen with the BPF schedulers, which are only in the MPTCP
tree for the moment: they can pick several subflows at once, e.g.
mptcp_bpf_red.c in the BPF selftests. The next subflow doesn't even need
to be closed: if the previous one took all the data, tcp_push() is
called for the next one without going through mptcp_sendmsg_frag(), so
with the MSS of the previous one.

So this fix makes sense, but for mptcp-next. Can you please send a v2
with this prefix, without the "Fixes" and "Cc: stable" tags, and with
the BPF schedulers as the reason in the commit message?

[1]
https://lore.kernel.org/20261121-mptcp-cmason-fixes-v2-9-00327fd1de1f@kernel.org

(...)

> +					info.mss_now = 0;
> +					info.size_goal = 0;

Resetting mss_now is enough: size_goal is not used when mss_now is 0,
and tcp_send_mss() always sets both.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

