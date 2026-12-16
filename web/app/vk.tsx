"use client";

import {tr} from './locale'
import { useState, useEffect } from "react";
import { vkUrl } from "./sources";
export default function VK({ choose }: any) {
  const [app, set] = useState(false),
    [error, fail] = useState(false);
  useEffect(
    () =>
      set(
        navigator.userAgent.includes("Kinosfera/4") ||
          navigator.userAgent.includes("Kinosfera/5"),
      ),
    [],
  );
  return (
    <>
      {app && (
        <button className="primary" onClick={() => location.assign("/pick-vk")}>
          {tr("Открыть VK Видео в приложении ")}</button>
      )}
      <p>
        {tr("Вставьте ссылку на публичный ролик из VK Видео или ВКонтакте. Можно также отправить ссылку через системное меню «Поделиться». ")}</p>
      <form
        className="vkinput"
        onSubmit={(e) => {
          e.preventDefault();
          try {
            const url = vkUrl(
              String(new FormData(e.currentTarget).get("vk")).trim(),
            );
            if (!url) throw Error();
            choose([url, "VK Видео"]);
          } catch {
            fail(true);
          }
        }}
      >
        <input
          name="vk"
          required
          maxLength={1500}
          placeholder="https://vkvideo.ru/video-123_456"
        />
        <button className="primary">{tr("В комнату")}</button>
      </form>
      {error && (
        <p>{tr("Нужна ссылка на конкретное видео с номером автора и ролика.")}</p>
      )}
    </>
  );
}
