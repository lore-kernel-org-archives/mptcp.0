Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718803;
	b=ciloCFPAb2zp0SNf9oF5Grqm5dB4Xs5tDdWOmBhICTkZ/Z+9Fle2NE0AxDTDRW2GL7I4
	 3tJ/qyEPkm/WdYD8md8hFRmvSwqgs+Ghi8Zg2MspvkVtg99Rj+1XbAggzmRMWXXqWsqII
	 6bxxRZngSY7X4l34K2T+H7RK4JFDi2NeTiEfHi5Zje+/G0WJ0VbY4u0lKtyuEpJHXOZdM
	 /HoE94uhB7kqfB7qPwqZ5c1MuzBhzl/RgEcdYnpecofuO45H8zMuiYFUBpW2TKvuW5ltA
	 VRz9FfwSrVrbqTfGAR08beBQVtfTL/0QdyJAl5dcq7fFH9P6HjwiWh1SmPW/ewGT9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718803;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U6WFJiuFahQ91YoRiJseIfAbAXm1qyR8Luj/9rZWqwI=;
	b=Y3xlRS5fkkgsTQVBnZrWl+15/7z2KjF95EngWARVck/JMbF62SFbUf/7KX/khDNkIm/P
	 WLDhnie5Y1m8FhOikNs1aCnsZ+v4tx4ijGEIm14iWaE9CCRISBJzfHax/3az8np6rnuN3
	 QIaTWv6bOODmDJIgY7BTMh9kCLeqinHjKshroLSTMR6p4a7ly2MdBVe/owETXnNVphjC+
	 Q30bGVXO9BotTLD3c8Mrj2wu/eEtYC3TPoPkY4T2btcVPk1x0is6unuAMd3cBzzYIzFIf
	 r4JXFJUlPkqNR4ynvu65+e+99ZKiepR/TUasLdfXAOeLF/oerWhbxkb/uEe5DX7E/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIqmXFWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC16606A686
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 12:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIqmXFWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6CE21F000E8;
	Thu, 31 Dec 2026 12:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718802;
	bh=U6WFJiuFahQ91YoRiJseIfAbAXm1qyR8Luj/9rZWqwI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PIqmXFWO4ARcOvG72kokPDTyNu73EsLR9HLxczIrajILO0hP6IwqsETtTukQ7CCZa
	 lUy3kCffOHNkGFgRnr0C6eJM/75P5TNQZVYxdTk+/GXfE0gA8THc2Pd1OlPVqxPX95
	 loEbjTGMsI70GM+1TRrdIAyIgvQyeoEKoc6/Pn5Vfpf84njHsW4ejXBMwQ3D7u6bTD
	 8tvS2qWFrhRqvbyWNmw3nSFBMON5mey6C7Vc14vEh+/uSz01rfLYJNDdmpDs0z9tl9
	 2SwTilI9TwaAJNevNET2k7aQrrrLXwTFVZqbHQCT8YfvJ2qwmD0EdH70TSWK0SQB0x
	 EUXC10/PfnWsg==
Message-ID: <b254c5f2-d3fe-4b73-b7d9-80a70b3cf2b8@kernel.org>
Date: Thu, 31 Dec 2026 13:06:39 +0100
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
Subject: Re: [PATCH mptcp-next v2] mptcp: reset sendmsg info when switching
 subflows
Content-Language: fr
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 mptcp@lists.linux.dev, Sashiko <sashiko-bot@kernel.org>
References: <20261229092951.778075-1-zhangminghui01@kylinos.cn>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261229092951.778075-1-zhangminghui01@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Minghui,

On 29/12/2026 10:29, Minghui Zhang wrote:
> BPF schedulers (currently only in the MPTCP tree) can mark several
> subflows for one send; the in-kernel scheduler only picks one
> sendable subflow at a time. If the previous subflow takes all the
> data, or the next subflow cannot send, mss_now is not updated for the
> next subflow. mptcp_push_release() may then call tcp_push() with the
> previous MSS. The next subflow may still have queued data, so the
> wrong MSS can be used.
> 
> Reset mss_now after releasing the previous subflow and before locking
> the next one. mptcp_push_release() skips tcp_push() when mss_now is 0.
> size_goal needs no reset: it is not used when mss_now is 0, and
> tcp_send_mss() sets both.

Thank you, it looks good to me:

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

Only the MSS is reset now, so I suggest changing the title to:

  mptcp: reset the MSS when switching subflows

No need to send a v3 for that: I can do it when applying the patch.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

